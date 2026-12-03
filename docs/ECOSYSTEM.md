# AI.ALL ecosystem and Homebrew

This repository distributes the AI.ALL command-line tools through Homebrew. The product repositories own their code, package releases, and canonical technical documentation; this tap owns the Homebrew formulas and their update workflow.

## Repositories and responsibilities

| Repository | Package or role | What it owns |
| --- | --- | --- |
| [AI.ALL](https://github.com/ai-all-ai/aiall) | [`@ai.all/aiall`](https://www.npmjs.com/package/@ai.all/aiall) · `aiall` | Shared agent entrypoints, instruction routing, optional packs, and the canonical ecosystem registry. |
| [DS](https://github.com/ai-all-ai/ds) | [`@ai.all/ds`](https://www.npmjs.com/package/@ai.all/ds) · `ds` | Static-site build and delivery optimization: HTML minification, critical CSS, gzip/brotli precompression, and size reports. |
| [DS7](https://github.com/ai-all-ai/ds7) | [`@ai.all/ds7`](https://www.npmjs.com/package/@ai.all/ds7) · `ds7` | Web engineering standards, architecture guidance, templates, and source/build quality checks. |
| [UI](https://github.com/ai-all-ai/ui) | [`@ai.all/ui`](https://www.npmjs.com/package/@ai.all/ui) · `ui` | Vue components, design tokens, the Brandbook, developer tools, and source-media workflows. |
| [Homebrew Tap](https://github.com/ai-all-ai/homebrew-tap) | `ai-all-ai/tap` | Formula definitions and tested update pull requests for the four published npm CLIs. |

DS is currently a prerelease: its newest beta is also its npm `latest` dist-tag, so the `ds` formula installs that beta. The live version badges are in the [README](../README.md#current-versions). The canonical product boundaries, dependency details, and version sources are maintained in [AI.ALL's ecosystem guide](https://github.com/ai-all-ai/aiall/blob/main/docs/ECOSYSTEM.md).

## How the products fit together

- **AI.ALL** works on its own. It creates and checks shared agent entrypoints; packs are optional and do not install DS7 or UI by themselves.
- **DS7** provides standards and checks that can be used without the UI integration. Its current Nuxt initializer uses AI.ALL for shared instructions and UI for components, styles, and the Brandbook.
- **DS** optimizes the built output of a static site. It works on its own as the `ds` CLI and Node API, and offers an optional Nuxt module.
- **UI** can be used without AI.ALL or DS7. Vue is required; Nuxt and `sharp` are optional peers for their respective integrations.
- **Homebrew** installs the published CLI packages and their npm dependencies. Node.js is required. It does not replace npm as the package source or publish product releases.

## Install the command-line tools

```bash
brew tap ai-all-ai/tap
brew install aiall ds ds7 ui
```

The tap formulas use the packages' npm `latest` dist-tags. They do not independently follow `next`; if npm `latest` itself points to a prerelease, the corresponding Homebrew formula follows that version. Check the [AI.ALL npm organization](https://www.npmjs.com/org/ai.all) before installing when the release channel matters.

## Release and update flow

1. Release a package from its owning repository. Publish the exact version to npm and verify the npm dist-tag and tarball.
2. Keep dependencies resolvable before release: publish UI before a DS7 release that raises its UI dependency range, and publish AI.ALL first when another package changes the shared pack or registry contract.
3. The tap updater checks the npm `latest` tag every six hours and accepts a repository-dispatch request from a release workflow. It verifies the registry tarball integrity and computes the formula SHA-256.
4. The updater runs the Homebrew formula checks and opens a version-specific pull request. A maintainer reviews and merges that PR; automation does not write to `main` or auto-merge.
5. After merging, users run `brew update` and `brew upgrade <formula>`.

The tap cannot fix a failed npm publication or promote an npm dist-tag. Resolve those in the product repository first. See the [tap README](../README.md) for workflow details and local checks, and each product repository's release guide for its package-specific process.
