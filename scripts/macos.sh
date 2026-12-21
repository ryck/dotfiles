#!/usr/bin/env bash

# macOS settings that can't live in a config file. Safe to run again.
#
#   ./scripts/macos.sh
#
# Some settings only take effect after logging out and back in.

if [ "$(uname)" != "Darwin" ]; then
  echo "Skipping macOS settings on non-macOS platform"
  exit 0
fi

# Keyboard: the Globe (fn) key does nothing, so tinycast can use it for
# hold-to-talk dictation. 0 Do Nothing, 1 Change Input Source,
# 2 Show Emoji & Symbols, 3 Start Dictation.
defaults write com.apple.HIToolbox AppleFnUsageType -int 0

# Spotlight: free ⌘Space for tinycast's launcher, and ⌥⌘Space with it.
# Only the shortcuts: indexing stays on, since Mail, Finder and app search
# use it. 64 is "Show Spotlight search", 65 "Show Finder search window".
_disable_hotkey() {
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$1" \
    "<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>$2</integer></array><key>type</key><string>standard</string></dict></dict>"
}
_disable_hotkey 64 1048576 # ⌘Space
_disable_hotkey 65 1572864 # ⌥⌘Space

# Apply keyboard settings without logging out
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

echo "macOS settings applied. Some may need you to log out and back in."
