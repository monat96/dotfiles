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

This repo is public, so the clone needs no authentication at all — which is what
makes it work on a locked-down work machine (see below).

`chezmoi init` prompts for the personal git identity and whether this is a work
machine. Answer yes on a work machine and it also asks for the work name, work email,
work git host, and work org.

`chezmoi apply` then does the rest: installs everything in `Brewfile`, clones Oh My
Zsh and its plugins, fetches `fzf-git.sh` and the navi cheatsheets, installs node
(LTS) via mise, and installs SDKMAN.

JDKs are not installed automatically — pick them per machine:

```sh
sdk install java 21.0.9-librca
sdk install gradle
```

## On a work machine

Company code lives on **GitHub Enterprise Managed Users (EMU)**. Two things about EMU
shape this setup:

- A managed account **cannot reach anything outside the enterprise**, so it can never
  clone a personal repo. Keeping this repo **public** sidesteps that entirely: the
  clone is anonymous and no personal GitHub login is needed on the work machine.
- With EMU the work host is usually **github.com itself** — the same host as personal
  repos. So the work git identity is matched on the **org path**, not the hostname.

Answer the `chezmoi init` prompts with the values from an actual company repo's
remote URL:

| prompt | EMU on github.com | EMU on a dedicated host |
| --- | --- | --- |
| work git host | `github.com` | `acme.ghe.com` |
| work org | `acme-corp` (**required**) | leave blank |

### Git identity

`~/.gitconfig` carries the **personal** identity. On a work machine it also gains an
`includeIf` that pulls in `~/.gitconfig-work` for any repo whose remote matches the
company — `https://github.com/acme-corp/**` for EMU-on-github.com, or the whole host
on a dedicated one. Company repos therefore commit with the work address and
everything else stays personal, wherever the repo lives on disk. Nothing to remember,
and no way to leak the wrong address into a company commit.

### Pushing changes from a work machine

`chezmoi update` (pull + apply) works anonymously. **Pushing** back to this repo does
need the personal account, which an EMU-authenticated machine cannot provide — so
make config changes on the personal machine and `chezmoi update` at work. If you do
need to push from work, give the personal account its own SSH alias:

```sshconfig
# ~/.ssh/config
Host github.com-personal
    HostName github.com
    IdentityFile ~/.ssh/id_ed25519_personal
    IdentitiesOnly yes
```

```sh
chezmoi cd
git remote set-url origin git@github.com-personal:monat96/dotfiles.git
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
