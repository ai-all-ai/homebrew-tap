#!/usr/bin/env bash
set -euo pipefail

export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_INSTALL_UPGRADE=1
export NONINTERACTIVE=1

name="${1:?Usage: test-formula.sh <formula>}"
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
formula_path="$root/Formula/$name.rb"
formula_ref="ai-all-ai/tap/$name"

version="$(node "$root/scripts/update-formula.mjs" --current "$name")"
ruby -c "$formula_path"

brew tap ai-all-ai/tap
tap_formula="$(brew --repository ai-all-ai/tap)/Formula/$name.rb"
# setup-homebrew symlinks the tap to the checkout, where cp would fail
if [[ ! "$formula_path" -ef "$tap_formula" ]]; then
  cp "$formula_path" "$tap_formula"
fi

# Trust only the formula being tested
brew trust --formula "$formula_ref"

brew audit --strict --online "$formula_ref"
brew install --build-from-source "$formula_ref"
brew test "$formula_ref"

actual_version="$("$(brew --prefix "$formula_ref")/bin/$name" --version)"
if [[ "$actual_version" != "$version" ]]; then
  echo "Installed CLI version $actual_version does not match formula version $version" >&2
  exit 1
fi
echo "Homebrew formula and installed CLI both report version $version"
