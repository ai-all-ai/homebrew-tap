import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import {
  decideVersion,
  formulaNames,
  readFormulaVersion,
  updateFormula,
} from '../scripts/update-formula.mjs';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const read = (...parts) => fs.readFileSync(path.join(root, ...parts), 'utf8');
const readFormula = (name) => read('Formula', `${name}.rb`);
const updater = read('.github', 'workflows', 'update-formula.yml');

test('version decisions follow SemVer precedence', () => {
  for (const [current, published, status] of [
    ['0.2.0', '0.2.0', 'unchanged'],
    ['0.2.0', '0.1.0', 'older'],
    ['0.2.9', '0.3.0', 'update'],
    ['0.4.0-beta.3', '0.4.0-beta.4', 'update'],
    ['0.4.0-beta.4', '0.4.0-beta.3', 'older'],
    ['0.4.0-beta.9', '0.4.0-beta.10', 'update'],
    ['0.4.0-beta.10', '0.4.0', 'update'],
    ['0.4.0', '0.4.0-beta.10', 'older'],
  ])
    assert.deepEqual(decideVersion(current, published), { status }, `${current} -> ${published}`);
});

test('malformed package versions are rejected', () => {
  assert.throws(() => decideVersion('0.2.0', 'not-a-version'), /Invalid npm version/);
});

test('every formula is valid and belongs to its own package', () => {
  for (const name of formulaNames)
    for (const other of formulaNames) {
      if (name === other) assert.ok(readFormulaVersion(readFormula(name), name));
      else assert.throws(() => readFormulaVersion(readFormula(name), other), /must run/);
    }
});

test('a formula with a foreign URL or a mismatched version is rejected', () => {
  const formula = readFormula('ds7');
  const version = readFormulaVersion(formula, 'ds7');
  assert.throws(
    () => readFormulaVersion(formula.replace('registry.npmjs.org', 'example.com'), 'ds7'),
    /not the official npm tarball/,
  );
  assert.throws(
    () => readFormulaVersion(formula.replace(`ds7-${version}.tgz`, 'ds7-0.0.1.tgz'), 'ds7'),
    /not the official npm tarball/,
  );
  assert.throws(
    () => readFormulaVersion(formula.replace(/^  sha256 .*\n/m, ''), 'ds7'),
    /exactly one sha256/,
  );
});

test('unknown and missing formula names are rejected', async () => {
  await assert.rejects(updateFormula('unknown'), /Unknown formula: unknown/);
  await assert.rejects(updateFormula(), /Unknown formula/);
});

test('workflows and README cover every formula', () => {
  const matrix = `        formula:\n${formulaNames.map((name) => `          - ${name}\n`).join('')}`;
  assert.ok(read('.github', 'workflows', 'test-formula.yml').includes(matrix));
  assert.ok(updater.includes(matrix));
  assert.ok(updater.includes(`options: [all, ${formulaNames.join(', ')}]`));
  for (const name of formulaNames)
    assert.ok(read('README.md').includes(`brew install ai-all-ai/tap/${name}\n`), name);
});

test('the updater opens a pull request only for a new version', () => {
  assert.match(updater, /if: steps\.update\.outputs\.changed == 'true'/);
});

test('updater commits follow the commit conventions', () => {
  const subject =
    "'chore(${{ matrix.formula }}): update formula to ${{ steps.update.outputs.version }}'";
  for (const line of [
    'author: Igor Orlov <ai.all.ruw@gmail.com>',
    'committer: Igor Orlov <ai.all.ruw@gmail.com>',
    `commit-message: ${subject}`,
    `title: ${subject}`,
  ])
    assert.ok(updater.includes(`          ${line}\n`), line);
  assert.doesNotMatch(updater, /signoff/);
});
