#!/bin/bash

# =============================================================================
#  defaults.sh — macOS System Preferences
#
#  Applies sensible system settings via the macOS `defaults` command.
#  Safe to re-run — each command is idempotent.
#
#  Changes to Finder take effect after it restarts (done at end of script).
#  Some system-level settings require a full restart to take effect.
#
#  Usage:
#    bash defaults.sh
# =============================================================================

set -e

echo "→ Applying macOS system preferences..."

# --- Finder ---

# Show hidden files (dotfiles, .DS_Store, etc.)
defaults write com.apple.finder AppleShowAllFiles -bool true

# Show full file extensions for all files
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Show the path bar at the bottom of every Finder window
defaults write com.apple.finder ShowPathbar -bool true

# Show the status bar (item count, available disk space)
defaults write com.apple.finder ShowStatusBar -bool true

# List folders before files when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Unhide the ~/Library folder (hidden by default since macOS Lion)
chflags nohidden ~/Library

# --- Save Dialogs ---

# Expand save dialogs to full view by default
# Prevents the collapsed "Where do you want to save this?" sheet
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true

# --- Security ---

# Disable the Gatekeeper "Are you sure you want to open this?" launch dialog
defaults write com.apple.LaunchServices LSQuarantine -bool false

# --- Trackpad ---

# Enable tap-to-click (no need to physically press down)
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write NSGlobalDomain com.apple.mouse.tapBehavior -int 1

# --- Keyboard ---

# Increase key repeat speed — noticeably faster for coding and navigation
# KeyRepeat: delay between repeats (lower = faster). Default is 6.
# InitialKeyRepeat: pause before repeating starts. Default is 25.
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# --- Apply ---

# Restart Finder so the above settings take effect immediately
killall Finder 2>/dev/null || true

echo "  ✓ macOS preferences applied."
