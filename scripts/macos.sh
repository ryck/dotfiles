#!/usr/bin/env bash

# Optional macOS settings that can't live in a config file. Safe to run again.
# `bootstrap` asks before running it; run it on its own with:
#
#   ./scripts/macos.sh
#
# Some settings only take effect after logging out and back in.

# `defaults` and these settings only exist on macOS
if [ "$(uname)" != "Darwin" ]; then
  # Say why nothing happened
  echo "Skipping macOS settings on non-macOS platform"
  # Not an error: a Linux machine just has nothing to do here
  exit 0
fi

# ------------------------------------------------------------------------------
# Globe key
# ------------------------------------------------------------------------------

# System Settings → Keyboard → "Press 🌐 key to": Do Nothing, so tinycast can
# use the key for hold-to-talk dictation.
# Values: 0 Do Nothing, 1 Change Input Source, 2 Show Emoji & Symbols,
# 3 Start Dictation.
defaults write com.apple.HIToolbox AppleFnUsageType -int 0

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
# Apply
# ------------------------------------------------------------------------------

# Reload keyboard settings now instead of at the next login. Private to macOS
# and silent, so a failure here only means "log out to see the change".
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

# Tell the user it's done, and about the login caveat
echo "macOS settings applied. Some may need you to log out and back in."
