#
# ~/.zprofile (login shells)
#

# Homebrew
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# mise's tools for login shells that don't load ~/.zshrc, where mise is activated
path=("$HOME/.local/share/mise/shims" $path)
