# dotfiles

macOS shell environment managed with [chezmoi](https://www.chezmoi.io).

Ghostty + zsh + starship (pure) + atuin + fzf + fzf-tab + fzf-git, with mise for
node and SDKMAN for the JVM toolchain.

## Set up a new machine

Install [Homebrew](https://brew.sh) first, then:

```sh
brew install chezmoi
chezmoi init --apply monat96
```

`chezmoi init` prompts for `name`, `email`, and whether this is a work machine —
answer with your **work** address on a work machine and it lands in `~/.gitconfig`.

`chezmoi apply` then does the rest: installs everything in `Brewfile`, clones Oh My
Zsh and its plugins, fetches `fzf-git.sh` and the navi cheatsheets, installs node
(LTS) via mise, and installs SDKMAN.

JDKs are not installed automatically — pick them per machine:

```sh
sdk install java 21.0.9-librca
sdk install gradle
```

## Day-to-day

```sh
chezmoi edit ~/.zshrc     # edit a managed file
chezmoi diff              # preview what would change
chezmoi apply             # apply changes
chezmoi cd                # drop into the source repo to commit/push
chezmoi update            # git pull + apply (use on the other machine)
```

To start managing a new file: `chezmoi add ~/.config/foo/bar`.

## Colour scheme

Every tool follows the terminal's 16-colour ANSI palette, so **the Ghostty theme is
the single source of truth** — change `theme` in the Ghostty config and bat, fzf,
delta and git diff all follow. The one exception is `LS_COLORS` (file-type colours),
which uses vivid's full-truecolor `catppuccin-mocha`; keep its flavour in sync with
Ghostty's theme if you ever switch.

## Keymap

```
Ctrl-R   atuin history search (global)     Up       atuin history (this session)
Ctrl-T   find file (fzf)                   Alt-C    cd into subdirectory (fzf)
Ctrl-G   fzf-git prefix (Ctrl-G ? = list)  Ctrl-O   navi cheatsheets
Ctrl-F   tmux sessionizer                  Tab      fzf-tab completion
```
