#!/usr/bin/env bash

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

missing=()
for command_name in git zsh starship; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        missing+=("$command_name")
    fi
done

if (( ${#missing[@]} > 0 )); then
    printf 'Error: missing required command(s): %s\n' "${missing[*]}" >&2
    printf 'Install the missing command(s) and run this installer again.\n' >&2
    exit 1
fi

git -C "$REPO_DIR" submodule update --init --recursive

link_file() {
    local source="$1"
    local target="$2"

    if [[ ! -f "$source" ]]; then
        printf 'Error: expected file does not exist: %s\n' "$source" >&2
        return 1
    fi

    if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
        printf 'OK      %s is already linked\n' "$target"
        return
    fi

    if [[ -d "$target" && ! -L "$target" ]]; then
        printf 'Error: refusing to replace directory: %s\n' "$target" >&2
        return 1
    fi

    mkdir -p "$(dirname "$target")"

    if [[ -e "$target" || -L "$target" ]]; then
        local timestamp backup suffix
        timestamp="$(date +%Y%m%d-%H%M%S)"
        backup="${target}.backup-${timestamp}"
        suffix=1

        while [[ -e "$backup" || -L "$backup" ]]; do
            backup="${target}.backup-${timestamp}-${suffix}"
            suffix=$((suffix + 1))
        done

        mv "$target" "$backup"
        printf 'Backed up %s to %s\n' "$target" "$backup"
    fi

    ln -s "$source" "$target"
    printf 'Linked  %s -> %s\n' "$target" "$source"
}

link_file "$REPO_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$REPO_DIR/starship/starship.toml" "$HOME/.config/starship.toml"

printf '\nDone. Start a new zsh session to load the configuration.\n'
