# Contributing to the AI.ALL Homebrew tap

## Before you start

- Report a problem with a tool in the repository of its package. This repository only owns the formulas and their updater.
- Do not update versions by hand: the [updater](docs/RELEASE.md) does it.

## Development

The unit tests and the formatting check need Node.js 22 or newer. The formula test also needs Homebrew and Ruby, and installs the formula on your computer.

```bash
node --test                                                                  # updater, workflow and README tests
npx --yes prettier@3.10.3 --check "**/*.{js,mjs,cjs,json,yml,yaml}"          # formatting
bash scripts/test-formula.sh ds7                                             # audit, install and test one formula
```

| File | Purpose |
| --- | --- |
| `Formula/NAME.rb` | Installs the npm package `@ai.all/NAME`. |
| `scripts/update-formula.mjs` | Updates a formula to npm `latest`. With `--current`, checks it and prints its version. |
| `scripts/test-formula.sh` | Audits, installs and tests a formula with Homebrew. |
| `test/update-formula.test.mjs` | Tests the updater, and checks that the workflows and the README list every formula. |

CI runs all checks on Linux for every pull request and every push to `main`.

## Rules

- A formula has the name of its npm package and of its command.
- A formula installs only the official tarball from `registry.npmjs.org`.
- To add a formula, create `Formula/NAME.rb` and add the name to both workflows and to the README. The tests fail until all lists match.
- Every document is in English.

## Code style

Prettier formats JavaScript, JSON and YAML. `brew audit` checks the formulas.

## Commits and pull requests

- Commits follow Conventional Commits with no trailers, for example `fix(ds7): ...` or `docs(tap): ...`.
- One pull request changes one thing.

## Release

Merging to `main` makes a change available to users. See [Formula updates](docs/RELEASE.md).
