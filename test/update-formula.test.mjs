import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { decideVersion, readFormulaVersion, updateFormula } from '../scripts/update-formula.mjs';

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..');
const workflowPath = path.join(root, '.github', 'workflows', 'update-formula.yml');

test('unchanged published npm 0.2.0 cannot request a PR', () => {
  const workflow = fs.readFileSync(workflowPath, 'utf8');
  const decision = decideVersion('0.2.0', '0.2.0');
  assert.deepEqual(decision, { status: 'unchanged' });
  assert.notEqual(decision.status, 'update');
  assert.match(workflow, /if: steps\.update\.outputs\.changed == 'true'/);
});

test('updater commits follow the commit conventions', () => {
  const workflow = fs.readFileSync(workflowPath, 'utf8');
  const subject =
    "'chore(${{ matrix.formula }}): update formula to ${{ steps.update.outputs.version }}'";
  for (const line of [
    'author: ai-all-ai <ai.all.ruw@gmail.com>',
    'committer: ai-all-ai <ai.all.ruw@gmail.com>',
    `commit-message: ${subject}`,
    `title: ${subject}`,
  ]) {
    assert.ok(workflow.includes(`          ${line}\n`), line);
  }
  assert.doesNotMatch(workflow, /signoff/);
});

test('older registry versions never cause a formula downgrade', () => {
  assert.deepEqual(decideVersion('0.2.0', '0.1.0'), { status: 'older' });
});

test('a newer npm latest prerelease is eligible for a formula update', () => {
  assert.deepEqual(decideVersion('0.4.0-beta.3', '0.4.0-beta.4'), { status: 'update' });
  assert.deepEqual(decideVersion('0.4.0-beta.4', '0.4.0-beta.3'), { status: 'older' });
});

test('prerelease ordering follows SemVer precedence', () => {
  assert.deepEqual(decideVersion('0.4.0-beta.9', '0.4.0-beta.10'), { status: 'update' });
  assert.deepEqual(decideVersion('0.4.0-beta.10', '0.4.0'), { status: 'update' });
  assert.deepEqual(decideVersion('0.4.0', '0.4.0-beta.10'), { status: 'older' });
});

test('a newer stable npm version is eligible for a formula update', () => {
  assert.deepEqual(decideVersion('0.2.9', '0.3.0'), { status: 'update' });
});

test('a stable release replaces a prerelease formula of the same version', () => {
  assert.deepEqual(decideVersion('0.4.0-beta.4', '0.4.0'), { status: 'update' });
});

test('all supported CLI formulas pass the version parser', () => {
  for (const formula of ['aiall', 'ds', 'ds7', 'ui']) {
    const contents = fs.readFileSync(path.join(root, 'Formula', `${formula}.rb`), 'utf8');
    assert.ok(readFormulaVersion(contents, formula));
  }
});

test('ds and ds7 formulas are not confused by the URL parser', () => {
  const ds = fs.readFileSync(path.join(root, 'Formula', 'ds.rb'), 'utf8');
  const ds7 = fs.readFileSync(path.join(root, 'Formula', 'ds7.rb'), 'utf8');
  assert.ok(readFormulaVersion(ds, 'ds'));
  assert.ok(readFormulaVersion(ds7, 'ds7'));
  assert.throws(() => readFormulaVersion(ds, 'ds7'));
  assert.throws(() => readFormulaVersion(ds7, 'ds'));
});

test('unknown formula names are rejected instead of updating AI.ALL by default', async () => {
  await assert.rejects(updateFormula('unknown'), /Unknown formula: unknown/);
});

test('malformed package versions are rejected', () => {
  assert.throws(() => decideVersion('0.2.0', 'not-a-version'), /Invalid npm version/);
});
