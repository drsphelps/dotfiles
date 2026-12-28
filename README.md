# Dotfiles

A minimal zsh setup with Starship, inline history suggestions, syntax highlighting, and `z` directory jumping.

## New machine (macOS)

Prerequisites:

- Git and zsh (provided by macOS and its developer tools)
- [Starship](https://starship.rs/guide/#%EF%B8%8F-installation), for example: `brew install starship`

Then run:

```bash
git clone https://github.com/drsphelps/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
exec zsh
```

The installer checks for `git`, `zsh`, and `starship`, initializes the plugin submodules, and creates these symlinks:

```text
~/.zshrc -> ~/dotfiles/zsh/.zshrc
~/.config/starship.toml -> ~/dotfiles/starship/starship.toml
```

Existing files or conflicting symlinks are moved to a timestamped `.backup-*` path beside the original. The installer does not install packages, change the login shell, or overwrite directories. It is safe to run again.

## Configuration

- Edit `zsh/.zshrc` for shell and plugin configuration.
- Edit `starship/starship.toml` for the prompt.
- Plugins are pinned as Git submodules under `zsh/plugins`.
- `~/.zprofile` and other machine-specific files are intentionally not managed.

To update the repository and check out its pinned plugin revisions:

```bash
git -C ~/dotfiles pull
~/dotfiles/install.sh
```

Plugin updates are deliberate: update the desired submodule revisions, test them, and commit the changed submodule pointers.

## Included plugins

- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions): inline history-based suggestions; accept with End or Right Arrow.
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting): command-line syntax highlighting.
- [rupa/z](https://github.com/rupa/z): jump to frequently used directories with `z <name>`.
