#!/bin/sh
# SDKMAN (java, gradle). Installed via the official command from https://sdkman.io/install
# rcupdate=false because .zshrc (chezmoi-managed) already sources sdkman-init.sh.
# The installer requires Bash 4+, which macOS does not ship — Homebrew's bash
# (in the Brewfile) provides it, so run the installer with that one explicitly.
set -e

[ -d "$HOME/.sdkman" ] && exit 0

BASH_BIN="$(brew --prefix)/bin/bash"
if [ ! -x "$BASH_BIN" ]; then
  echo "Homebrew bash not found. Run 'brew bundle install' first, then: chezmoi apply"
  exit 1
fi

echo "Installing SDKMAN..."
curl -s "https://get.sdkman.io?rcupdate=false" | SDKMAN_DIR="$HOME/.sdkman" "$BASH_BIN"

echo "SDKMAN installed. Install your JDKs with, e.g.:"
echo "    sdk install java 21.0.9-librca"
echo "    sdk install gradle"
