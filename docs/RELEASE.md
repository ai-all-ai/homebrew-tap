# Formula updates

How a published npm version reaches Homebrew users, for maintainers of the tap and of the packages.

## Before the release

- Publish the package to npm first, from its own repository. A formula cannot point to a version that npm does not have.
- Follow the [release order](https://github.com/ai-all-ai/aiall/blob/main/docs/ECOSYSTEM.md#release-order) of the packages. Homebrew installs npm dependencies only when they are at least one day old, so a DS7 release that needs a UI, DS or AI.ALL version published the same day cannot be installed with Homebrew until that version is a day old.

## Publish

1. The [Update Homebrew formula](https://github.com/ai-all-ai/homebrew-tap/actions/workflows/update-formula.yml) workflow looks for new versions every six hours, and when a package release sends the `formula-update` event. To start it by hand, choose **Run workflow** on `main` and select one formula or `all`.
2. For each formula it reads the npm `latest` dist-tag. It does nothing if the version is unchanged, and never downgrades a formula. If `latest` points to a pre-release, the formula follows it.
3. It checks the package name, the tarball URL and the SHA-512 integrity of the tarball, then writes the new URL, version and SHA-256 to `Formula/NAME.rb`, where `NAME` is the formula.
4. It runs `brew audit`, installs the formula and runs `brew test`.
5. If everything passes, it opens a pull request from the `automation/NAME` branch, or updates the one that is already open.
6. A maintainer reviews the pull request and merges it. The workflow never merges it and never writes to `main`.

GitHub does not start the test workflow for pull requests that the updater opens, because the updater has already run the same checks. To repeat them, start [Test Homebrew formula](https://github.com/ai-all-ai/homebrew-tap/actions/workflows/test-formula.yml) on the pull request branch.

## After the release

Check the new version on your computer:

```bash
brew update
brew upgrade ds7
ds7 --version
```

## Failed updates

If no pull request appears, open the failed workflow run.

| Cause | What to do |
| --- | --- |
| npm does not have the version or the tarball yet | Publish the package, then run the workflow again. |
| npm finds no matching version of a dependency | The dependency is probably less than one day old. Wait; a later scheduled run opens the pull request. |
| Audit, installation or test fails | Fix the formula here, or the package in its own repository, then run the workflow again. |
