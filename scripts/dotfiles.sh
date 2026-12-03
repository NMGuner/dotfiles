#!/usr/bin/env zsh

# Run from the repo root so the dotfiles/ path below works from any folder
cd "$(dirname "$0")/.." || exit 1

function linkIt() {
	local repo="$PWD"
	local backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
	local files=(${(f)"$(git ls-files dotfiles)"})
	local file src target link

	# Link each tracked file, never a folder, so programs can't write their own files
	# (such as gpg's private keys) into the repo
	for file in $files; do
		src="$repo/$file"
		target="$HOME/${file#dotfiles/}"
		[[ -e "$src" ]] || continue
		[[ -L "$target" && "$(readlink "$target")" == "$src" ]] && continue

		mkdir -p "${target:h}"
		if [[ -e "$target" || -L "$target" ]]; then
			mkdir -p "$backup/${${target#$HOME/}:h}"
			mv "$target" "$backup/${target#$HOME/}"
			echo "Backed up $target"
		fi
		ln -s "$src" "$target"
		echo "Linked $target"
	done

	# Remove links to files that have since been deleted from the repo
	for file in ${(u)${files:h}}; do
		for link in "$HOME${file#dotfiles}"/*(N@D); do
			if [[ "$(readlink "$link")" == "$repo/dotfiles/"* && ! -e "$link" ]]; then
				rm "$link"
				echo "Removed stale link $link"
			fi
		done
	done

	# gpg warns unless only the owner can access its folder
	chmod 700 ~/.gnupg
	[[ -d "$backup" ]] && echo "Replaced files were moved to $backup"
	echo "Dotfiles are linked into your home directory."
}

if [[ "$1" == "--force" || "$1" == "-f" ]]; then
	linkIt;
else
	if read -q "?This links the dotfiles into your home directory, moving existing files to ~/.dotfiles-backup. Continue? (y/n) "; then
		echo "";
		linkIt;
	else
		echo "";
		echo "Skipped linking dotfiles.";
	fi;
fi;
unset -f linkIt;
