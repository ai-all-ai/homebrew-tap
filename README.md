# homebrew-tap

Official Homebrew tap for the AI-ALL, DS, DS7, and UI CLI tools.

## Install and upgrade

```bash
brew tap ai-all-ai/tap
brew install aiall
brew install ds
brew install ds7
brew install ui
```

To upgrade an existing installation after a formula update is merged:

```bash
brew update
brew upgrade aiall ds ds7 ui
```

The formulas install the published `@ai.all/aiall`, `@ai.all/ds`, `@ai.all/ds7`, and `@ai.all/ui` npm packages and require Node.js. DS is currently a prerelease: its npm `latest` dist-tag points to the newest beta (see the badges below), so `brew install ds` installs it.

## Current versions

| Formula | Package | npm `latest` | npm `next` | GitHub release |
| --- | --- | --- | --- | --- |
| `aiall` | [`@ai.all/aiall`](https://www.npmjs.com/package/@ai.all/aiall) | [![npm latest](https://img.shields.io/npm/v/@ai.all/aiall?label=latest)](https://www.npmjs.com/package/@ai.all/aiall) | [![npm next](https://img.shields.io/npm/v/@ai.all/aiall/next?label=next)](https://www.npmjs.com/package/@ai.all/aiall?activeTab=versions) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/aiall?include_prereleases&label=release)](https://github.com/ai-all-ai/aiall/releases) |
| `ds` | [`@ai.all/ds`](https://www.npmjs.com/package/@ai.all/ds) | [![npm latest](https://img.shields.io/npm/v/@ai.all/ds?label=latest)](https://www.npmjs.com/package/@ai.all/ds) | [![npm next](https://img.shields.io/npm/v/@ai.all/ds/next?label=next)](https://www.npmjs.com/package/@ai.all/ds?activeTab=versions) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/ds?include_prereleases&label=release)](https://github.com/ai-all-ai/ds/releases) |
| `ds7` | [`@ai.all/ds7`](https://www.npmjs.com/package/@ai.all/ds7) | [![npm latest](https://img.shields.io/npm/v/@ai.all/ds7?label=latest)](https://www.npmjs.com/package/@ai.all/ds7) | [![npm next](https://img.shields.io/npm/v/@ai.all/ds7/next?label=next)](https://www.npmjs.com/package/@ai.all/ds7?activeTab=versions) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/ds7?include_prereleases&label=release)](https://github.com/ai-all-ai/ds7/releases) |
| `ui` | [`@ai.all/ui`](https://www.npmjs.com/package/@ai.all/ui) | [![npm latest](https://img.shields.io/npm/v/@ai.all/ui?label=latest)](https://www.npmjs.com/package/@ai.all/ui) | [![npm next](https://img.shields.io/npm/v/@ai.all/ui/next?label=next)](https://www.npmjs.com/package/@ai.all/ui?activeTab=versions) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/ui?include_prereleases&label=release)](https://github.com/ai-all-ai/ui/releases) |

The formulas follow npm `latest`; for DS, which has only prereleases so far, they follow the newest prerelease. The badges are live and update on their own; `brew info <formula>` shows the version the tap installs right now.

## AI.ALL ecosystem

This tap distributes the command-line tools; it is not a separate product or the source of their documentation. See the [ecosystem guide](docs/ECOSYSTEM.md) for what each repository owns, how the packages depend on one another, and how releases reach Homebrew.

## Formula updates

The `Update Homebrew formula` workflow checks the npm registry every six hours and can also be started manually from **Actions → Update Homebrew formula → Run workflow** on `main`, for one formula or, with the input left empty, for all four.

For each formula (`aiall`, `ds`, `ds7`, and `ui`), the workflow reads the package's npm `latest` dist-tag, validates the package/version/tarball URL, downloads the published archive, checks the registry SHA-512 integrity, and computes SHA-256 itself. It follows that tag even when it points to a prerelease, compares versions using SemVer precedence, does nothing when the version is unchanged, and refuses to downgrade the formula. The `next` dist-tag is not followed independently. When a newer version is published, the workflow changes only that package's `Formula/<name>.rb`, then runs Ruby syntax validation, `brew audit`, installation, and `brew test` before opening or updating a version-specific PR. Its commits and PR titles use `chore(<formula>): update formula to <version>`. It never writes directly to `main` or auto-merges.

The formula version follows npm `latest`: a new AI-ALL, DS, DS7, or UI release gets an update PR within about six hours of publication and reaches this tap once the PR is merged. If `latest` points to a prerelease, the matching formula is also a prerelease until a stable release moves `latest`. Publish to npm first; the formula cannot update before npm has the version.

Review the PR diff and its **Checks** before merging. The updater uses the repository's least-privilege `GITHUB_TOKEN`. GitHub does not automatically start new workflows for PRs created using that token; the updater therefore runs formula validation before opening the PR. To run the PR workflow explicitly, open **Actions → Test Homebrew formula → Run workflow** and select the PR branch.

If a scheduled run reports that npm metadata or the tarball is not yet available, no PR is opened; retry with **Run workflow** or wait for the next six-hour check. For audit, install, or test failures, inspect the failed Actions step, fix the formula or release issue, then rerun the workflow. The updater cannot publish npm versions; publish and verify the npm package first.

## Local checks

```bash
node --test
npx --yes prettier@3.10.2 --check "**/*.{js,mjs,cjs,json,yml,yaml}"
ruby -c Formula/aiall.rb
ruby -c Formula/ds.rb
ruby -c Formula/ds7.rb
ruby -c Formula/ui.rb
bash scripts/test-formula.sh Formula/aiall.rb
bash scripts/test-formula.sh Formula/ds.rb
bash scripts/test-formula.sh Formula/ds7.rb
bash scripts/test-formula.sh Formula/ui.rb
```

`scripts/test-formula.sh` runs Homebrew audit, installation, formula tests, and an explicit installed CLI version comparison on Linux or macOS with Homebrew available. CI runs it on Linux runners.
