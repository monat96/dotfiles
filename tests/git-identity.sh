#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
sandbox=$(mktemp -d)
export HOME="$sandbox" GIT_CONFIG_NOSYSTEM=1
trap 'rm -rf "$sandbox"' EXIT
unset GIT_CONFIG_GLOBAL
git init -q "$HOME/repo"

render() {
    cat > "$HOME/config.toml" <<EOF
[data]
work = true
name = "Personal #1"
email = "personal@example.org"
workName = "Work"
workEmail = "work@example.org"
workHost = "$1"
workOrg = "$2"
EOF
    chezmoi -c "$HOME/config.toml" execute-template < dot_gitconfig.tmpl > "$HOME/.gitconfig"
}

check_email() {
    git -C "$HOME/repo" config --local remote.origin.url "$1"
    actual=$(git -C "$HOME/repo" config user.email)
    if [ "$actual" != "$2@example.org" ]; then
        echo "Unexpected Git identity for $1" >&2
        exit 1
    fi
}

render github.com acme
chezmoi -c "$HOME/config.toml" execute-template < dot_gitconfig-work.tmpl > "$HOME/.gitconfig-work"
check_email https://github.com/acme/project.git work
check_email git@github.com:acme/project.git work
check_email https://github.com/acme-other/project.git personal
check_email git@github.com:other/project.git personal

render git.example.org ""
check_email git@git.example.org:acme/project.git work
check_email https://git.example.org/acme/project.git work
check_email https://github.com/acme/project.git personal

for org in "" "*"; do
    if render github.com "$org" 2>"$HOME/error"; then
        echo "Accepted an unsafe organization scope" >&2
        exit 1
    fi
    grep -q workOrg "$HOME/error"
done
