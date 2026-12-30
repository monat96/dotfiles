#!/bin/sh
set -eu

if [ ! -f "$HOME/.oh-my-zsh/oh-my-zsh.sh" ]; then
  git clone --depth=1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi
