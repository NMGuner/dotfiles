# Agent guide

Personal macOS setup: dotfiles, Homebrew packages, language runtimes and system settings.

## Layout

- `bootstrap.sh`: first-time setup; runs the scripts below in order.
- `scripts/`: `dotfiles.sh`, `brew.sh`, `mise.sh`, `android.sh`, `zsh.sh`, `macos.sh`. Each can be run on its own.
- `dotfiles/`: files that `dotfiles.sh` symlinks into `~`, one link per file.
- `Brewfile`: Homebrew formulae and casks, installed by `brew.sh`.
- `prek.toml`: lint hooks.

## How things work

- The files in `dotfiles/` are symlinked, so editing one changes the live config at once. After adding or removing a file there, run `scripts/dotfiles.sh` to update the links.
- Never link a whole folder, such as `~/.gnupg`: programs would write their own files (like gpg's keys) into the repo.
- Language runtimes, Rust included, are listed in `dotfiles/.config/mise/config.toml` and installed by `mise.sh`.
- Machine- or employer-specific git settings go in `~/.gitconfig.local`, never in this repo.
- `macos.sh` mostly holds settings that System Settings has no switch for; leave the rest to the UI.

## Conventions

- Scripts use zsh (`#!/usr/bin/env zsh`); only `bootstrap.sh` uses bash.
- In the `Brewfile`, put a one-line comment above each entry, using Homebrew's own description.
- Commit messages are a single conventional-commit subject line with no body and no co-author trailer, such as `fix(scripts): ...`. Scopes in use: `dotfiles`, `scripts`, `brewfile`. Keep each commit to one change.

## Checks

- Run `prek install` once per clone; the hooks then run on every commit.
- `prek run --all-files` checks everything: zsh syntax (`zsh -n`), shellcheck for bash, whitespace, final newlines and TOML.
- Test changes to `dotfiles.sh` against a throwaway `HOME` before running it for real.
