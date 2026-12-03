# NMGuner’s dotfiles

Personal configuration for setting up a MacOS system including the dotfiles, tools and applications.

## Installation

Firstly, clone the repository and review the contents and configuration in order to adjust to your liking. Following that, run the install script;

```bash
./bootstrap.sh
```
### Updating dotfiles

`dotfiles.sh` symlinks each file in the `dotfiles` directory into the home directory, so edits on either side change the same file and show up in the repo right away. Files it would replace are moved to `~/.dotfiles-backup`.

Run `dotfiles.sh` again after adding or removing a file in `dotfiles`, or after moving the repo, since the links point to the repo's location. It also restores a link that a program replaced with a regular file.

### Other scripts

There are certain shell scripts here that setup more than just dotfiles in home directory such as `android.sh`, `mise.sh` and so on. These can be used to update setup configurations for the associated tools or system settings.

### Language runtimes

[mise](https://mise.jdx.dev/) installs the tools listed in `dotfiles/.config/mise/config.toml`, including Rust through rustup. After changing that file, run `mise.sh`.

### Lint hooks

[prek](https://prek.j178.dev/) checks the shell scripts (zsh syntax, and shellcheck for bash), whitespace and line endings before each commit, using the hooks in `prek.toml`. Enable them once per clone:

```bash
prek install
```

To check every file, run `prek run --all-files`.

## Making updates

### Updating Brewfile

In order to update the Brewfile, you can run the following command to generate a new one:

```bash
brew bundle dump --file=Brewfile-$(date +%Y.%m.%d-%H.%M.%S) --force --formula --cask --tap
```

This will create a new Brewfile with the current state of installed packages, which can then be reviewed and merged into the main `Brewfile`. The generated file will have a timestamp in its name for easy identification and these files are ignored in version control.

If you want to update the Brewfile without creating a new one and skip reviewing, you can run:

```bash
brew bundle dump --file=Brewfile --force --formula --cask --tap
```
