#!/usr/bin/env zsh

# Run from the repo root so the dotfiles/ path below works from any folder
cd "$(dirname "$0")/.." || exit 1

function configureIt() {
	rsync -avh --no-perms dotfiles/ ~;
	# --no-perms gives new files default permissions; gpg warns unless only the owner can access its folder
	chmod -R go-rwx ~/.gnupg;
	echo "Dotfiles have been copied to your home directory.";
}

if [[ "$1" == "--force" || "$1" == "-f" ]]; then
	configureIt;
else
	if read -q "?This may overwrite existing files in your home directory. Are you sure? (y/n) "; then
		echo "";
		configureIt;
	else
		echo "";
		echo "Skipped copying dotfiles.";
	fi;
fi;
unset -f configureIt;
