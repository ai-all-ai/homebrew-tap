# AI.ALL Homebrew tap

[![CI](https://github.com/ai-all-ai/homebrew-tap/actions/workflows/test-formula.yml/badge.svg?branch=main)](https://github.com/ai-all-ai/homebrew-tap/actions/workflows/test-formula.yml) [![MIT license](https://img.shields.io/badge/license-MIT-green)](LICENSE)

```bash
brew install ai-all-ai/tap/ds7
ds7 --help
```

The tap installs the AI.ALL command-line tools with Homebrew: `aiall`, `ds`, `ds7` and `ui`. Each formula installs the published npm package of the same name; the packages are developed and released in their own repositories.

## Documentation map

| If you need to | Start with |
| --- | --- |
| Install a command | [Install](#install) |
| Upgrade or remove a command | [Commands](#commands) |
| See which versions are published | [Formulas](#formulas) |
| Learn how a release reaches Homebrew, or fix a failed update | [Formula updates](docs/RELEASE.md) |
| Change a formula or the updater | [Contributing](CONTRIBUTING.md) |
| Understand how the products fit together | [AI.ALL ecosystem](https://github.com/ai-all-ai/aiall/blob/main/docs/ECOSYSTEM.md) |

## Install

Requires macOS or Linux with [Homebrew](https://brew.sh). Homebrew installs Node.js as a dependency. Install only the commands you need, from any folder:

```bash
brew install ai-all-ai/tap/aiall
brew install ai-all-ai/tap/ds
brew install ai-all-ai/tap/ds7
brew install ai-all-ai/tap/ui
```

Use the full `ai-all-ai/tap/...` name the first time. It adds the tap and trusts only that formula. Homebrew 6 and newer [does not load formulas from a third-party tap](https://docs.brew.sh/Tap-Trust) until they are trusted.

To add a package to a project instead, install it from npm as its own README describes.

## Commands

The examples use `ds7`; `aiall`, `ds` and `ui` work the same way.

| Command | What it does |
| --- | --- |
| `brew update && brew upgrade ds7` | Upgrades the command to the newest formula. |
| `brew info ds7` | Shows the version that the tap installs. |
| `ds7 --version` | Shows the installed version. |
| `ds7 --help` | Lists the commands of the tool. |
| `brew uninstall ds7` | Removes the command. |

## Formulas

| Formula | Purpose | npm `latest` | GitHub release |
| --- | --- | --- | --- |
| [`aiall`](https://github.com/ai-all-ai/aiall) | Shared instructions and packs for AI coding agents | [![npm latest](https://img.shields.io/npm/v/@ai.all/aiall?label=latest)](https://www.npmjs.com/package/@ai.all/aiall) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/aiall?label=release)](https://github.com/ai-all-ai/aiall/releases) |
| [`ds`](https://github.com/ai-all-ai/ds) | Static-site build and delivery optimization | [![npm latest](https://img.shields.io/npm/v/@ai.all/ds?label=latest)](https://www.npmjs.com/package/@ai.all/ds) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/ds?label=release)](https://github.com/ai-all-ai/ds/releases) |
| [`ds7`](https://github.com/ai-all-ai/ds7) | Web engineering standards, templates and quality checks | [![npm latest](https://img.shields.io/npm/v/@ai.all/ds7?label=latest)](https://www.npmjs.com/package/@ai.all/ds7) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/ds7?label=release)](https://github.com/ai-all-ai/ds7/releases) |
| [`ui`](https://github.com/ai-all-ai/ui) | Vue components, design tokens and developer tools | [![npm latest](https://img.shields.io/npm/v/@ai.all/ui?label=latest)](https://www.npmjs.com/package/@ai.all/ui) | [![GitHub release](https://img.shields.io/github/v/release/ai-all-ai/ui?label=release)](https://github.com/ai-all-ai/ui/releases) |

The badges show the published versions. A formula can be behind them until its update pull request is merged.

## AI.ALL ecosystem

The tap only distributes the tools. Product boundaries, dependencies and the release order are in the [AI.ALL ecosystem guide](https://github.com/ai-all-ai/aiall/blob/main/docs/ECOSYSTEM.md).

## Release

The tap has no versions or tags of its own: a formula change is available to users as soon as it is on `main`. See [Formula updates](docs/RELEASE.md).

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md) to change a formula and [SECURITY.md](SECURITY.md) to report a vulnerability.

## License

[MIT](LICENSE)
