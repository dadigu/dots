#!/usr/bin/env bash
# macOS preferences, applied by `dots install macos` (bundles/macos). Idempotent.
set -euo pipefail

# ── Look ─────────────────────────────────────────────────────────────────────
# Dark mode
defaults write NSGlobalDomain AppleInterfaceStyle -string Dark
# Hide Siri from the menu bar
defaults write com.apple.Siri StatusMenuVisible -bool false

# ── Input ────────────────────────────────────────────────────────────────────
# Disable "natural" scrolling
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false
# Key repeat instead of the press-and-hold accent menu
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
# Full keyboard navigation (Tab through all controls)
defaults write NSGlobalDomain AppleKeyboardUIMode -int 2
# Tap to click
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1
# No smart quotes or dashes
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
# Fast key repeat (UI minimums are 15 and 2)
defaults write -g InitialKeyRepeat -int 10
defaults write -g KeyRepeat -int 1
# Ctrl + scroll zooms, and the zoom follows keyboard focus
defaults write com.apple.universalaccess closeViewScrollWheelToggle -bool true
defaults write com.apple.universalaccess HIDScrollZoomModifierMask -int 262144
defaults write com.apple.universalaccess closeViewZoomFollowsFocus -bool true

# ── Screen ───────────────────────────────────────────────────────────────────
# Ask for the password 5 seconds after sleep or the screen saver
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 5
# Screenshots: PNG, no window shadow
defaults write com.apple.screencapture type -string png
defaults write com.apple.screencapture disable-shadow -bool true
# Subpixel font rendering on non-Apple displays
defaults write NSGlobalDomain AppleFontSmoothing -int 2

# ── Windows ──────────────────────────────────────────────────────────────────
# Clicking the wallpaper doesn't move all windows aside
defaults write com.apple.WindowManager EnableStandardClickToShowDesktop -bool false
# No margins around windows tiled by macOS
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false
# Save and print dialogs open expanded
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true
# New documents save to disk, not iCloud
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false

# ── Finder ───────────────────────────────────────────────────────────────────
# New windows open the home folder
defaults write com.apple.finder NewWindowTarget -string PfHm
defaults write com.apple.finder NewWindowTargetPath -string "file://$HOME/"
# Search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string SCcf
# No recent tags in the sidebar
defaults write com.apple.finder ShowRecentTags -bool false
# External drives, servers and removable media on the desktop (not the internal disk)
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool false
defaults write com.apple.finder ShowMountedServersOnDesktop -bool true
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true
# Open a Finder window when a volume is mounted
defaults write com.apple.frameworks.diskimages auto-open-ro-root -bool true
defaults write com.apple.frameworks.diskimages auto-open-rw-root -bool true
defaults write com.apple.finder OpenWindowForNewRemovableDisk -bool true
# No window or Get Info animations
defaults write com.apple.finder DisableAllAnimations -bool true
# List view by default (Nlsv list, icnv icons, clmv columns, Flwv gallery)
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv
# Hidden files, all extensions, status bar, path bar
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder ShowPathbar -bool true
# Select text in Quick Look
defaults write com.apple.finder QLEnableTextSelection -bool true
# No warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
# Spring-loading delay for folders
defaults write NSGlobalDomain com.apple.springing.delay -float 0.5
# No .DS_Store files on network and USB volumes
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true
# Folders first when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# ── Dock ─────────────────────────────────────────────────────────────────────
# Auto-hide instantly, tiny icons, no magnification, no recent apps
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0
defaults write com.apple.dock tilesize -float 16
defaults write com.apple.dock largesize -float 16
defaults write com.apple.dock magnification -bool false
defaults write com.apple.dock show-recents -bool false
# Don't rearrange Spaces by recent use
defaults write com.apple.dock mru-spaces -bool false

# ── Time Machine ─────────────────────────────────────────────────────────────
# Don't offer new disks as backup volumes
defaults write com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true
