# dotfiles

macOS shell environment managed with [chezmoi](https://www.chezmoi.io).

Ghostty + zsh + starship (pure) + atuin + fzf + fzf-tab + fzf-git, with mise for
node and SDKMAN for the JVM toolchain.

## Set up a new machine

This repo is **private**, so git has to be able to authenticate to github.com
*before* chezmoi can clone it. `gh` is in the `Brewfile`, but the Brewfile is only
installed *during* `chezmoi apply` — so install `gh` up front, by hand:

```sh
# 1. Homebrew (https://brew.sh), then the two tools needed to bootstrap:
brew install chezmoi gh

# 2. Authenticate to github.com as monat96 — required to clone this repo.
gh auth login --hostname github.com

# 3. Clone and apply.
chezmoi init --apply monat96
```

Step 3 prompts for the personal git identity and whether this is a work machine.
Answer yes on a work machine and it also asks for the work name, work email, and the
company GitHub Enterprise host.

`chezmoi apply` then does the rest: installs everything in `Brewfile`, clones Oh My
Zsh and its plugins, fetches `fzf-git.sh` and the navi cheatsheets, installs node
(LTS) via mise, and installs SDKMAN.

JDKs are not installed automatically — pick them per machine:

```sh
sdk install java 21.0.9-librca
sdk install gradle
```

### On a work machine

Company code lives on a **GitHub Enterprise** host, which is a different host from
github.com, so the two sets of credentials coexist — `gh` holds one token per host.
Log in to the company host as well:

```sh
gh auth login --hostname github.acme.com
```

Order does not matter here: `gh` stores the token in its own config (which chezmoi
does not manage), and the matching `credential.helper` line for the GHE host is part
of the `~/.gitconfig` template, so it survives every `chezmoi apply`.

### Git identity

`~/.gitconfig` carries the **personal** identity. On a work machine it also gains an
`includeIf` that pulls in `~/.gitconfig-work` for any repo whose remote points at the
company GHE host — so company repos commit with the work address and everything else
stays personal, wherever the repo happens to live on disk. Nothing to remember, and
no way to leak the wrong address into a company commit.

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
