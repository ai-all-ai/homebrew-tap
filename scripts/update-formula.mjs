import { createHash } from 'node:crypto';
import { gunzipSync } from 'node:zlib';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');

const registry = 'https://registry.npmjs.org';

// Every Formula/<name>.rb installs the npm package @ai.all/<name> and its <name> command.
export const formulaNames = fs
  .readdirSync(path.join(root, 'Formula'))
  .filter((file) => file.endsWith('.rb'))
  .map((file) => file.slice(0, -'.rb'.length))
  .sort();

function formulaPath(name) {
  if (!formulaNames.includes(name)) throw Error(`Unknown formula: ${name}`);
  return path.join(root, 'Formula', `${name}.rb`);
}

const patterns = {
  url: /^  url "([^"]+)"$/gm,
  sha256: /^  sha256 "([0-9a-f]{64})"$/gm,
  assertion: /^    assert_match "([^"]+)", shell_output\("#\{bin\}\/([^" ]+) --version"\)$/gm,
};

function matchOne(contents, field) {
  const matches = [...contents.matchAll(patterns[field])];
  if (matches.length !== 1)
    throw Error(`Formula must contain exactly one ${field} line, found ${matches.length}`);
  return matches[0];
}

const tarballUrlFor = (name, version) => `${registry}/@ai.all/${name}/-/${name}-${version}.tgz`;

const versionPattern =
  /^(0|[1-9]\d*)\.(0|[1-9]\d*)\.(0|[1-9]\d*)(?:-([0-9A-Za-z.-]+))?(?:\+[0-9A-Za-z.-]+)?$/;

function parseVersion(version) {
  if (typeof version !== 'string') throw Error('npm registry response is missing a version string');
  const match = versionPattern.exec(version);
  if (!match) throw Error(`Invalid npm version: ${version}`);
  return {
    parts: match.slice(1, 4).map(BigInt),
    prerelease: match[4] ?? null,
  };
}

export function decideVersion(currentVersion, publishedVersion) {
  const current = parseVersion(currentVersion);
  const published = parseVersion(publishedVersion);
  for (let i = 0; i < 3; i++) {
    if (published.parts[i] > current.parts[i]) return { status: 'update' };
    if (published.parts[i] < current.parts[i]) return { status: 'older' };
  }
  const prereleaseOrder = comparePrerelease(current.prerelease, published.prerelease);
  if (prereleaseOrder < 0) return { status: 'update' };
  if (prereleaseOrder > 0) return { status: 'older' };
  return { status: 'unchanged' };
}

function comparePrerelease(current, published) {
  if (current === null) return published === null ? 0 : 1;
  if (published === null) return -1;

  const currentParts = current.split('.');
  const publishedParts = published.split('.');
  for (let i = 0; i < Math.max(currentParts.length, publishedParts.length); i++) {
    const currentPart = currentParts[i];
    const publishedPart = publishedParts[i];
    if (currentPart === undefined) return -1;
    if (publishedPart === undefined) return 1;
    if (currentPart === publishedPart) continue;

    const currentNumeric = /^\d+$/.test(currentPart);
    const publishedNumeric = /^\d+$/.test(publishedPart);
    if (currentNumeric && publishedNumeric) {
      return BigInt(currentPart) < BigInt(publishedPart) ? -1 : 1;
    }
    if (currentNumeric !== publishedNumeric) return currentNumeric ? -1 : 1;
    return currentPart < publishedPart ? -1 : 1;
  }
  return 0;
}

export function readFormulaVersion(contents, name) {
  const url = matchOne(contents, 'url')[1];
  matchOne(contents, 'sha256');
  const [, version, command] = matchOne(contents, 'assertion');
  if (command !== name) throw Error(`Formula test must run ${name} --version, not ${command}`);
  parseVersion(version);
  if (url !== tarballUrlFor(name, version))
    throw Error(`Formula URL is not the official npm tarball of ${name} ${version}: ${url}`);
  return version;
}

function tarEntry(buffer, target) {
  const archive = gunzipSync(buffer);
  for (let offset = 0; offset + 512 <= archive.length;) {
    const header = archive.subarray(offset, offset + 512);
    if (header.every((byte) => byte === 0)) break;
    const text = (start, end) => header.subarray(start, end).toString('utf8').replace(/\0.*$/s, '');
    const name = text(0, 100);
    const prefix = text(345, 500);
    const fullName = prefix ? `${prefix}/${name}` : name;
    const sizeText = text(124, 136).trim().replace(/\0/g, '');
    const size = Number.parseInt(sizeText || '0', 8);
    if (!Number.isSafeInteger(size) || size < 0)
      throw Error('Invalid npm tarball archive entry size');
    const start = offset + 512;
    if (fullName === target) {
      const type = header[156];
      if (type !== 0 && type !== 48) throw Error('npm tarball package.json is not a regular file');
      if (start + size > archive.length) throw Error('Truncated npm tarball package.json entry');
      return JSON.parse(archive.subarray(start, start + size).toString('utf8'));
    }
    offset = start + Math.ceil(size / 512) * 512;
  }
  throw Error('npm tarball does not contain package/package.json');
}

async function fetchFromRegistry(url) {
  const response = await fetch(url);
  if (!response.ok)
    throw Error(`npm registry request failed (${response.status} ${response.statusText}): ${url}`);
  if (new URL(response.url).origin !== registry)
    throw Error(`npm registry redirected outside ${registry}: ${url}`);
  return response;
}

async function getLatestPackage(name) {
  const metadata = await (await fetchFromRegistry(`${registry}/@ai.all/${name}/latest`)).json();
  if (metadata.name !== `@ai.all/${name}`)
    throw Error(`Unexpected package name from npm registry: ${metadata.name}`);
  parseVersion(metadata.version);
  if (metadata.dist?.tarball !== tarballUrlFor(name, metadata.version))
    throw Error(`Refusing unexpected npm tarball URL: ${metadata.dist?.tarball}`);
  if (typeof metadata.dist.integrity !== 'string')
    throw Error('npm registry response is missing dist.integrity');
  return metadata;
}

function verifyIntegrity(bytes, integrity) {
  const tokens = integrity.split(/\s+/);
  const sha512 = tokens.find((token) => token.startsWith('sha512-'));
  if (!sha512 || !/^sha512-[A-Za-z0-9+/]+={0,2}$/.test(sha512))
    throw Error('npm dist.integrity has no valid SHA-512 entry');
  const expected = Buffer.from(sha512.slice('sha512-'.length), 'base64');
  const actual = createHash('sha512').update(bytes).digest();
  if (expected.length !== actual.length || !actual.equals(expected))
    throw Error('Downloaded npm tarball does not match registry dist.integrity');
}

function writeOutput(changed, version, status) {
  if (process.env.GITHUB_OUTPUT)
    fs.appendFileSync(process.env.GITHUB_OUTPUT, `changed=${changed}\nversion=${version}\n`);
  console.log(`Homebrew formula update status: ${status}; npm version: ${version}`);
}

export async function updateFormula(name) {
  const file = formulaPath(name);
  const original = fs.readFileSync(file, 'utf8');
  const currentVersion = readFormulaVersion(original, name);
  const { version, dist } = await getLatestPackage(name);
  const { status } = decideVersion(currentVersion, version);
  if (status !== 'update') return writeOutput(false, version, status);

  const bytes = Buffer.from(await (await fetchFromRegistry(dist.tarball)).arrayBuffer());
  verifyIntegrity(bytes, dist.integrity);
  const archivePackage = tarEntry(bytes, 'package/package.json');
  if (archivePackage.name !== `@ai.all/${name}` || archivePackage.version !== version)
    throw Error(
      `Tarball package identity mismatch: ${archivePackage.name}@${archivePackage.version}`,
    );

  // readFormulaVersion has checked that each line occurs exactly once.
  const updated = original
    .replace(patterns.url, `  url "${dist.tarball}"`)
    .replace(patterns.sha256, `  sha256 "${createHash('sha256').update(bytes).digest('hex')}"`)
    .replace(
      patterns.assertion,
      `    assert_match "${version}", shell_output("#{bin}/${name} --version")`,
    );
  readFormulaVersion(updated, name);
  fs.writeFileSync(file, updated);
  writeOutput(true, version, 'updated');
}

// Usage: update-formula.mjs <formula>            update the formula to npm latest
//        update-formula.mjs --current <formula>  validate the formula and print its version
async function main([first, second]) {
  if (first === '--current')
    console.log(readFormulaVersion(fs.readFileSync(formulaPath(second), 'utf8'), second));
  else await updateFormula(first);
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  main(process.argv.slice(2)).catch((error) => {
    console.error(`Homebrew formula update failed: ${error.message}`);
    if (/ETARGET|No matching version/i.test(error.message)) {
      console.error(
        'Hint: Homebrew waits 24 hours before installing newly published npm dependencies; retry after the cooldown.',
      );
    }
    process.exitCode = 1;
  });
}
