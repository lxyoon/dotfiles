#!/bin/zsh
# Re-runnable macOS defaults for an agentic-coding workstation (2026-12-14)
# Dock
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock tilesize -int 44
defaults write com.apple.dock show-recents -bool false
# Trackpad tap-to-click
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
# Fast key repeat (takes effect after logout/login)
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
# Finder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder NewWindowTarget -string "PfHm"
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/"
# Screenshots
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"
# Battery percentage
defaults -currentHost write com.apple.controlcenter BatteryShowPercentage -bool true
# Rectangle
defaults write com.knollsoft.Rectangle gapSize -float 8
killall Dock Finder SystemUIServer ControlCenter 2>/dev/null
pkill -x Rectangle; sleep 1; open -a Rectangle
