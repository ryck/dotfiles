#!/usr/bin/env bash

# Optional macOS settings that can't live in a config file. Safe to run again.
# `bootstrap` asks before running it; run it on its own with:
#
#   ./scripts/macos.sh
#
# Rules: no sudo, nothing deleted, nothing that weakens security.
# Some settings only take effect after logging out and back in.
# Inspired by https://github.com/mathiasbynens/dotfiles/blob/main/.macos
#
# Last tested on macOS 27.3 (26C62), 21 December 2026. Apple renames and
# drops these keys between releases: after a macOS upgrade, check that each
# setting still shows up in System Settings, then update this line, the
# README's "macOS settings" section and the website's reference page.

# `defaults` and these settings only exist on macOS
if [ "$(uname)" != "Darwin" ]; then
  # Say why nothing happened
  echo "Skipping macOS settings on non-macOS platform"
  # Not an error: a Linux machine just has nothing to do here
  exit 0
fi

# ------------------------------------------------------------------------------
# Keyboard and typing
# ------------------------------------------------------------------------------

# System Settings → Keyboard → "Press 🌐 key to": Do Nothing, so tinycast can
# use the key for hold-to-talk dictation.
# Values: 0 Do Nothing, 1 Change Input Source, 2 Show Emoji & Symbols,
# 3 Start Dictation.
defaults write com.apple.HIToolbox AppleFnUsageType -int 0

# Key repeat at the fastest the Settings slider allows (lower is faster).
# Press-and-hold stays on, so holding a letter still offers á, é, ñ; repeat
# applies to the other keys (arrows, delete, space).
defaults write NSGlobalDomain KeyRepeat -int 2
# Shortest delay before repeating starts, also the slider's minimum
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# Keyboard navigation: Tab moves through every control in dialogs, not just
# text fields (2 is the Settings toggle's "on")
defaults write NSGlobalDomain AppleKeyboardUIMode -int 2

# No smart quotes: “ ” breaks code and commands pasted from notes
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
# No smart dashes: -- stays two hyphens instead of becoming —
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
# No autocorrect, which rewrites flags, names and code
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# ------------------------------------------------------------------------------
# Trackpad
# ------------------------------------------------------------------------------

# Tap to click off (a click needs a press), for the built-in trackpad...
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool false
# ...for Bluetooth trackpads...
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool false
# ...and for the login screen
defaults -currentHost write NSGlobalDomain com.apple.mouse.tapBehavior -int 0

# ------------------------------------------------------------------------------
# System shortcuts
# ------------------------------------------------------------------------------

# Turns off one system shortcut (System Settings → Keyboard → Keyboard
# Shortcuts). The keys are written back unchanged, so the shortcut can be
# switched on again there.
#
#   _disable_hotkey <id> <type> <parameter>...
#
#   id         macOS's number for the shortcut (com.apple.symbolichotkeys)
#   type       "standard" for a key combo, "modifier" for a modifier-only one
#   parameter  the values macOS stores for its keys, in order
_disable_hotkey() {
  # Name the first two arguments; params collects the rest as plist XML
  local id=$1 type=$2 params="" p
  # Drop id and type, leaving only the key parameters in "$@"
  shift 2
  # Wrap each parameter as a plist integer
  for p in "$@"; do
    params+="<integer>$p</integer>"
  done
  # Replace just this shortcut's entry, leaving the others alone
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$id" \
    "<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array>$params</array><key>type</key><string>$type</string></dict></dict>"
}

# Spotlight: free ⌘Space for tinycast's launcher. Only the shortcuts: the
# index stays on, since Mail, Finder and app search use it.
# Parameters: 32 is the space character, 49 the Space key's code, then the
# modifiers (1048576 ⌘, 1572864 ⌥⌘).
_disable_hotkey 64 standard 32 49 1048576 # "Show Spotlight search", ⌘Space
_disable_hotkey 65 standard 32 49 1572864 # "Show Finder search window", ⌥⌘Space

# Dictation: no macOS shortcut, so only tinycast's starts dictation. macOS
# Dictation stays enabled, with nothing to trigger it.
# Parameters: 262144 is Control (pressed twice), then macOS's "no key" value.
_disable_hotkey 164 modifier 262144 9223372036854775807 # "Start Dictation"

# ------------------------------------------------------------------------------
# Dock, Spaces and hot corners
# ------------------------------------------------------------------------------

# Hide the Dock until the pointer reaches the edge
defaults write com.apple.dock autohide -bool true
# Dock icon size in points (Settings' "Size" slider)
defaults write com.apple.dock tilesize -int 35

# Keep Spaces in a fixed order, instead of rearranging by most recent use
defaults write com.apple.dock mru-spaces -bool false

# Top-right hot corner starts the screen saver, which locks (see below).
# Values: 0 none, 2 Mission Control, 3 Application Windows, 4 Desktop,
# 5 Start Screen Saver, 6 Disable Screen Saver, 10 Put Display to Sleep,
# 11 Launchpad, 12 Notification Center, 13 Lock Screen, 14 Quick Note.
defaults write com.apple.dock wvous-tr-corner -int 5
# No modifier key needed to trigger it
defaults write com.apple.dock wvous-tr-modifier -int 0

# Ask for the password as soon as the screen saver starts, so the corner
# locks the Mac. macOS ignores the old com.apple.screensaver keys for this,
# and sysadminctl needs your password, so only ask when it isn't set yet.
if ! sysadminctl -screenLock status 2>&1 | grep -q "immediate"; then
  # Explain the password prompt that follows
  echo "Locking the screen as soon as the screen saver starts needs your password:"
  # "-password -" prompts for it instead of taking it on the command line
  sysadminctl -screenLock immediate -password - || echo "Skipped: set it in System Settings → Lock Screen."
fi

# ------------------------------------------------------------------------------
# Finder
# ------------------------------------------------------------------------------

# Open folders in list view (Nlsv). Others: icnv icons, clmv columns,
# glyv gallery.
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"
# Show every file extension, in Finder and in open/save dialogs
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
# Path bar at the bottom of Finder windows
defaults write com.apple.finder ShowPathbar -bool true
# Status bar with item count and free space
defaults write com.apple.finder ShowStatusBar -bool true
# Sidebar shown in every window
defaults write com.apple.finder ShowSidebar -bool true
# Sidebar's Tags section starts collapsed (Apple's key really is "Sction")
defaults write com.apple.finder SidebarTagsSctionDisclosedState -bool false
# Sidebar favourites (Applications, Desktop, Documents, Downloads, Projects)
# live in a binary file macOS gives no command for, so set them by hand.
# Folders before files when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true
# Search the current folder, not the whole Mac (SCcf)
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
# No warning when changing a file's extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
# Show ~/Library, which macOS hides by default
chflags nohidden ~/Library

# Desktop: no icon for the internal disk...
defaults write com.apple.finder ShowHardDrivesOnDesktop -bool false
# ...but one for external drives...
defaults write com.apple.finder ShowExternalHardDrivesOnDesktop -bool true
# ...and for removable media such as SD cards and disk images
defaults write com.apple.finder ShowRemovableMediaOnDesktop -bool true

# No .DS_Store files on network shares...
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
# ...or on USB drives
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# ------------------------------------------------------------------------------
# Dialogs and documents
# ------------------------------------------------------------------------------

# Save dialogs open expanded, with the folder browser (older apps' key)...
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
# ...and newer apps' key
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
# Print dialogs open expanded, with all the options (older apps' key)...
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
# ...and newer apps' key
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint2 -bool true
# New documents save to disk by default, not to iCloud Drive
defaults write NSGlobalDomain NSDocumentSaveNewDocumentsToCloud -bool false
# TextEdit starts new documents as plain text (0), not rich text (1)
defaults write com.apple.TextEdit RichText -int 0

# ------------------------------------------------------------------------------
# Screenshots
# ------------------------------------------------------------------------------

# Make the screenshots folder, if it isn't there yet
mkdir -p "$HOME/Pictures/Screenshots"
# Save screenshots there instead of on the Desktop
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
# No drop shadow around window screenshots
defaults write com.apple.screencapture disable-shadow -bool true

# ------------------------------------------------------------------------------
# Other apps
# ------------------------------------------------------------------------------

# Time Machine stops offering every new disk as a backup drive
defaults write com.apple.TimeMachine DoNotOfferNewDisksForBackup -bool true
# Photos doesn't open when a phone or camera is plugged in
defaults -currentHost write com.apple.ImageCapture disableHotPlug -bool true

# ------------------------------------------------------------------------------
# Apply
# ------------------------------------------------------------------------------

# Reload keyboard settings now instead of at the next login. Private to macOS
# and silent, so a failure here only means "log out to see the change".
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

# Restart the apps that only read their settings at launch. They come back on
# their own; errors are hidden in case one isn't running.
for app in Dock Finder SystemUIServer; do
  # Quit it; launchd starts it again with the new settings
  killall "$app" &>/dev/null
done

# Tell the user it's done, and about the login caveat
echo "macOS settings applied. Some may need you to log out and back in."
