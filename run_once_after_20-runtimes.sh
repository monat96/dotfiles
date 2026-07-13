#!/bin/sh
# Runtimes that live outside Homebrew.
#   - node: pinned to LTS via mise (.config/mise/config.toml is chezmoi-managed,
#     so this just materialises what that file already declares).
set -e

if command -v mise >/dev/null; then
  echo "Installing mise-managed runtimes (node LTS)..."
  mise install
else
  echo "mise not found; skipping runtimes. Run 'chezmoi apply' after brew bundle completes."
fi
