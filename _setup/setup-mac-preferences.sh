#!/bin/zsh
set -e

if [[ "$OSTYPE" != darwin* ]]; then
  exit 0
fi
if (( EUID == 0 )); then
  echo "Run this script as a user." >&2
  exit 1
fi

# Clear pinned apps on each run. Keep the Dock small and on the left.
defaults write com.apple.dock persistent-apps -array
defaults write com.apple.dock tilesize -int 36
defaults write com.apple.dock orientation -string left
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0          # wait before showing
defaults write com.apple.dock autohide-time-modifier -float 0  # animation duration

# Keep Spaces in their manually arranged order.
defaults write com.apple.dock mru-spaces -bool false

# Open Finder windows at home and start searches in the current folder.
defaults write com.apple.finder NewWindowTarget -string PfHm
defaults write com.apple.finder FXDefaultSearchScope -string SCcf
defaults write com.apple.finder ShowStatusBar -bool false
defaults write com.apple.finder ShowPathbar -bool true
chflags nohidden "$HOME/Library"

# Finder already shows external disks and removable media on a fresh install.
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowMountedServersOnDesktop -bool true

# Skip .DS_Store files when browsing SMB shares.
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# Expand the folder browser each time a standard Save dialog opens.
defaults write -g _NSSavePanelForceExpandedOnOpen -bool true

# Tap to click on built-in and Bluetooth trackpads for this user.
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true

# Repeat held keys and keep typed spelling.
defaults write -g ApplePressAndHoldEnabled -bool false
defaults write -g NSAutomaticSpellingCorrectionEnabled -bool false

# Show the charge percentage when Battery is in the menu bar.
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true

# Silence volume-change feedback and interface sound effects.
defaults write -g com.apple.sound.beep.feedback -bool false
defaults write com.apple.systemsound com.apple.sound.uiaudio.enabled -int 0

screenshot_dir="$HOME/Pictures/Screenshots"
mkdir -p "$screenshot_dir"
defaults write com.apple.screencapture location -string "$screenshot_dir"

killall Dock 2>/dev/null || true
killall Finder 2>/dev/null || true
