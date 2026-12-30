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

## Use an existing checkout

Check the active repository with `chezmoi source-path`. Save any local edits there
before switching. To use a workspace checkout, set `sourceDir` at the top of
`~/.config/chezmoi/chezmoi.toml`, before `[data]`. Use the absolute path printed
by `pwd -P` in the checkout. Confirm the path with `chezmoi source-path` and
review `chezmoi diff` before you apply changes.

The first apply clones Oh My Zsh if it is missing. Use `omz update` to update
the framework. Chezmoi manages the plugins under `~/.oh-my-zsh/custom/plugins`.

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

Ghostty uses Catppuccin Mocha. The fzf picker uses the terminal palette.
Bat selects Catppuccin Mocha in `~/.config/bat/config`. Zsh uses vivid for
completion colours and clears `LS_COLORS` when it runs eza so that eza reads
`~/.config/eza/theme.yml`.

## Keymap

```
Ctrl-R   atuin history search (global)     Up       atuin history (this session)
Ctrl-T   find file (fzf)                   Alt-C    cd into subdirectory (fzf)
Ctrl-G   fzf-git prefix (Ctrl-G ? = list)  Ctrl-O   navi cheatsheets
Ctrl-X Ctrl-R   resume an Atuin thread     Tab      fzf-tab completion
```
