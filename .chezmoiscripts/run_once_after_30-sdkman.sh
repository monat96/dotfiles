#!/bin/sh
# SDKMAN (java, gradle). Installed via the official command from https://sdkman.io/install
# rcupdate=false because .zshrc (chezmoi-managed) already sources sdkman-init.sh.
# The installer requires Bash 4+, which macOS does not ship — Homebrew's bash
# (in the Brewfile) provides it, so run the installer with that one explicitly.
set -e

[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ] && exit 0

BASH_BIN="$(brew --prefix)/bin/bash"
if [ ! -x "$BASH_BIN" ]; then
  echo "Homebrew bash not found. Run 'brew bundle install' first, then: chezmoi apply"
  exit 1
fi

echo "Installing SDKMAN..."
installer=$(mktemp)
trap 'rm -f "$installer"' EXIT
curl -q --fail --silent --show-error --location --proto '=https' \
  --output "$installer" 'https://get.sdkman.io?rcupdate=false'
SDKMAN_DIR="$HOME/.sdkman" "$BASH_BIN" "$installer"
test -s "$HOME/.sdkman/bin/sdkman-init.sh"

echo "SDKMAN installed. Install your JDKs with, e.g.:"
echo "    sdk install java 21.0.9-librca"
echo "    sdk install gradle"
