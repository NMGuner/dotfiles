#!/usr/bin/env zsh

# The tools and versions are listed in ~/.config/mise/config.toml (copied there by dotfiles.sh).
# Run from the home folder so no project config gets picked up.
cd "$HOME" || exit 1

echo "Installing mise tools..."
mise install || exit 1

echo "Upgrading mise tools..."
# Stays within the versions in the config; --no-prune keeps the old installs
mise upgrade --no-prune || exit 1

# Register Java with macOS so /usr/libexec/java_home finds it
JAVA_INSTALL="$(mise where java)"
if [[ -d "$JAVA_INSTALL/Contents" ]]; then
    sudo mkdir -p /Library/Java/JavaVirtualMachines/mise-java.jdk
    sudo ln -sfn "$JAVA_INSTALL/Contents" /Library/Java/JavaVirtualMachines/mise-java.jdk/Contents
fi

echo "mise tools have been installed."
