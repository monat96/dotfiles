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

`chezmoi init` prompts for the personal git identity and whether this is a work
machine. Answer yes on a work machine and it additionally asks for the work name,
work email, and the company GitHub Enterprise host.

### On a work machine

This repo is private and lives on **github.com** under the personal account, while
company code lives on a separate **GitHub Enterprise** host. They are different
hosts, so their credentials coexist — but git must be able to authenticate to
github.com as `monat96` for the clone above to work:

```sh
gh auth login --hostname github.com     # personal, for this repo
gh auth login --hostname github.acme.com  # company GHE, if not already set up
```

(`gh auth switch` moves between them; SSH keys work equally well.)

### Git identity

`~/.gitconfig` carries the **personal** identity. On a work machine it also gains an
`includeIf` that pulls in `~/.gitconfig-work` for any repo whose remote points at the
company GHE host — so company repos commit with the work address and everything else
stays personal, wherever the repo happens to live on disk. Nothing to remember, and
no way to leak the wrong address into a company commit.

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
