# Security policy

## Supported versions

Only the formulas on `main` are supported.

## Reporting a vulnerability

Do not open a public issue. Use GitHub's private vulnerability reporting: open the **Security** tab of this repository and choose **Report a vulnerability**. The maintainer aims to reply within 7 days.

## In scope

- A formula that installs anything other than the official npm package.
- The updater accepting a package, tarball or checksum that does not match the npm registry.
- A workflow that exposes a token or can be used to change `main`.

## Out of scope

- Vulnerabilities in a tool itself. Report those in the repository of its package.
- Vulnerabilities in Homebrew or npm.
