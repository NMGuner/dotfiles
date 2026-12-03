#!/usr/bin/env zsh

echo "Applying MacOS settings..."
# https://macos-defaults.com/

# Close System Settings, to prevent it from overriding
# settings we’re about to change
osascript -e 'tell application "System Settings" to quit'

###############################################################################
# Screenshots                                                                 #
###############################################################################

# Set the screenshot location
mkdir -p ~/Pictures/Screenshots
defaults write com.apple.screencapture location "~/Pictures/Screenshots"

# Set to include date in screenshot filenames
defaults write com.apple.screencapture include-date -bool true

# Display thumbnail after taking a screenshot
defaults write com.apple.screencapture show-thumbnail -bool true

# Set the screenshot format to PNG
defaults write com.apple.screencapture type -string "png"

###############################################################################
# Finder & Files                                                              #
###############################################################################

# Finder: show hidden files by default
defaults write com.apple.finder AppleShowAllFiles -bool true

# Finder: show all filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Finder: show status bar
defaults write com.apple.finder ShowStatusBar -bool true

# Finder: show path bar
defaults write com.apple.finder ShowPathbar -bool true

# Finder: Use list view in all Finder windows by default
# Four-letter codes for the other view modes: `icnv`, `clmv`, `glyv`
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# Finder: Display full POSIX path as Finder window title
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true

# Finder: Keep folders on top when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# When performing a search, search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Avoid creating .DS_Store files on network or USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

###############################################################################
# Desktop                                                                     #
###############################################################################

# Keep folders on top when sorting by name on the desktop
defaults write com.apple.finder _FXSortFoldersFirstOnDesktop -bool true

###############################################################################
# Mail                                                                        #
###############################################################################

# Copy email addresses as `foo@example.com` instead of `Foo Bar <foo@example.com>` in Mail.app
defaults write com.apple.mail AddressesIncludeNameOnPasteboard -bool false

###############################################################################
# Photos                                                                      #
###############################################################################

# Prevent Photos from opening automatically when devices are plugged in
defaults -currentHost write com.apple.ImageCapture disableHotPlug -bool true

###############################################################################
# Simulator                                                                   #
###############################################################################

# Save simulator screenshots to custom location
mkdir -p ~/Pictures/"Simulator Screenshots"
defaults write com.apple.iphonesimulator ScreenShotSaveLocation -string "~/Pictures/Simulator Screenshots"

###############################################################################
# Development                                                                 #
###############################################################################

# Create Developer directory
mkdir -p ~/Developer

###############################################################################
# Completion                                                                  #
###############################################################################

# Restart the applications to apply changes
for app in "Mail" \
	"Photos" \
	"Safari" \
	"Finder" \
	"SystemUIServer"; do
	killall "${app}" &> /dev/null
done

echo "Applied MacOS settings."
echo "Note: some of these changes may require a logout/restart to take effect."
