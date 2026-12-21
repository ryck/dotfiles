#!/usr/bin/env bash

# Dotfiles and bootstrap installer
# Installs git, clones repository and symlinks dotfiles to your home directory

set -e
trap on_error SIGTERM

# shellcheck source=scripts/lib.sh
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh" || exit 1

# End section
finish() {
  success "Done!"
  echo
  sleep 1
}

# Set directory
export DOTFILES=${1:-"$HOME/.dotfiles"}
GITHUB_REPO_URL_BASE="https://github.com/ryck/dotfiles"
HOMEBREW_INSTALLER_URL="https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh"

on_start() {
  info "           __        __   ____ _  __           "
  info "      ____/ /____   / /_ / __/(_)/ /___   _____"
  info "     / __  // __ \ / __// /_ / // // _ \ / ___/"
  info "  _ / /_/ // /_/ // /_ / __// // //  __/(__  ) "
  info " (_)\__,_/ \____/ \__//_/  /_//_/ \___//____/  "
  info "                                               "
  info "                     by @ryck                  "
  info "                                               "

  info "This script will guide you through installing git, zsh and dofiles itself."
  echo "It will not install anything without your direct agreement!"
  echo
  read -p "Do you want to proceed with installation? [y/N] " -n 1 answer
  echo
  if [ "${answer}" != "y" ]; then
    exit
  fi
}

install_homebrew() {
  info "Trying to detect installed Homebrew..."

  if ! _exists brew; then
    echo "Seems like you don't have Homebrew installed!"
    read -p "Do you agree to proceed with Homebrew installation? [y/N] " -n 1 answer
    echo
    if [ "${answer}" != "y" ]; then
      return
    fi

    info "Installing Homebrew..."
    bash -c "$(curl -fsSL ${HOMEBREW_INSTALLER_URL})"
  else
    success "You already have Homebrew installed. Skipping..."
  fi

  finish
}

install_git() {
  info "Trying to detect installed Git..."

  if ! _exists git; then
    echo "Seems like you don't have Git installed!"
    read -p "Do you agree to proceed with Git installation? [y/N] " -n 1 answer
    echo
    if [ "${answer}" != "y" ]; then
      return
    fi

    info "Installing Git..."

    if [ "$(uname)" = "Darwin" ]; then
      brew install git
    elif [ "$(uname)" = "Linux" ]; then
      sudo apt install git
    else
      error "Error: Failed to install Git!"
      return
    fi
  else
    success "You already have Git installed. Skipping..."
  fi

  finish
}

setup_git_identity() {
  info "Checking your Git identity in ~/.gitlocal..."

  if ! _exists git; then
    error "Error: Git is not available, skipping identity"
    return
  fi

  local name email
  name=$(git config -f "$HOME/.gitlocal" user.name || true)
  email=$(git config -f "$HOME/.gitlocal" user.email || true)

  if [ -n "$name" ] && [ -n "$email" ]; then
    success "Git knows you as $name <$email>. Skipping..."
    finish
    return
  fi

  echo "Git needs your name and email to commit. Leave blank to skip."

  if [ -z "$name" ]; then
    read -r -p "Your name: " name
    [ -n "$name" ] && git config -f "$HOME/.gitlocal" user.name "$name"
  fi

  if [ -z "$email" ]; then
    read -r -p "Your email: " email
    [ -n "$email" ] && git config -f "$HOME/.gitlocal" user.email "$email"
  fi

  finish
}

install_zsh() {
  info "Trying to detect installed Zsh..."

  if ! _exists zsh; then
    echo "Seems like you don't have Zsh installed!"
    read -p "Do you agree to proceed with Zsh installation? [y/N] " -n 1 answer
    echo
    if [ "${answer}" != "y" ]; then
      return
    fi

    info "Installing Zsh..."

    if [ "$(uname)" = "Darwin" ]; then
      brew install zsh zsh-completions
    elif [ "$(uname)" = "Linux" ]; then
      sudo apt install zsh
    else
      error "Error: Failed to install Zsh!"
      return
    fi
  else
    success "You already have Zsh installed. Skipping..."
  fi

  if _exists zsh && [[ -z "$ZSH_VERSION" ]]; then
    info "Setting up Zsh as default shell..."

    echo "The script will ask you the password for sudo:"
    echo
    echo "1) When changing your default shell via chsh -s"
    echo

    chsh -s "$(command -v zsh)" || error "Error: Cannot set Zsh as default shell!"
  fi

  finish
}

install_software() {
  if [ "$(uname)" != "Darwin" ]; then
    return
  fi

  info "Installing software..."

  cd "$DOTFILES"

  # Homebrew Bundle
  if _exists brew; then
    brew bundle
  else
    error "Error: Brew is not available"
  fi

  cd -

  finish
}

setup_macos() {
  if [ "$(uname)" != "Darwin" ]; then
    return
  fi

  info "Optional macOS settings (scripts/macos.sh):"
  echo "- Globe key, Spotlight's ⌘Space and Dictation's shortcut freed for tinycast"
  echo "- faster key repeat, no smart quotes, smart dashes or autocorrect"
  echo "- Finder: list view, extensions, path and status bars, ~/Library shown"
  echo "- Dock hidden, Spaces in a fixed order, top-right corner locks the screen"
  echo "- screenshots in ~/Pictures/Screenshots, expanded save and print dialogs"
  echo "Every line is explained in scripts/macos.sh."
  read -p "Do you want to apply them? [y/N] " -n 1 answer
  echo
  if [ "${answer}" != "y" ]; then
    return
  fi

  "$DOTFILES/scripts/macos.sh"

  finish
}

install_runtimes() {
  if ! _exists mise; then
    error "Error: mise is not available, skipping runtimes"
    return
  fi

  info "Installing runtimes with mise (node, python, go, pnpm)..."

  # ~/.config/mise/config.toml is linked by ./install
  mise install

  finish
}

install_npm() {
  # Do not instal npm on non-macOS machines
  if [ "$(uname)" != "Darwin" ]; then
    return
  fi

  info "Installing global npm packages..."

  packages=(
    npkill
    fkill-cli
  )

  echo "Installing: ${packages[*]}"

  # Use mise's node, since the shell hasn't activated mise yet
  if _exists mise; then
    mise exec node -- npm install -g "${packages[@]}"
  elif _exists npm; then
    npm install -g "${packages[@]}"
  else
    error "Error: npm is not available"
  fi

  finish
}

on_finish() {
  echo
  success "Setup was successfully done!"
  success "Happy Coding!"
  echo
  echo -ne "$RED"'-_-_-_-_-_-_-_-_-_-_-_-_-_-_'
  echo -e  "$RESET""$BOLD"',------,'"$RESET"
  echo -ne "$YELLOW"'-_-_-_-_-_-_-_-_-_-_-_-_-_-_'
  echo -e  "$RESET""$BOLD"'|   /\_/\\'"$RESET"
  echo -ne "$GREEN"'-_-_-_-_-_-_-_-_-_-_-_-_-_-'
  echo -e  "$RESET""$BOLD"'~|__( ^ .^)'"$RESET"
  echo -ne "$CYAN"'-_-_-_-_-_-_-_-_-_-_-_-_-_-_'
  echo -e  "$RESET""$BOLD"'""  ""'"$RESET"
  echo
  info "P.S: Don't forget to restart a terminal :)"
  echo
}

on_error() {
  echo
  error "Wow... Something serious happened!"
  error "Though, I don't know what really happened :("
  error "In case, you want to help me fix this problem, raise an issue -> ${CYAN}${GITHUB_REPO_URL_BASE}issues/new${RESET}"
  echo
  exit 1
}

main() {
  on_start "$*"
  install_homebrew "$*"
  install_git "$*"
  setup_git_identity "$*"
  install_zsh "$*"
  install_software "$*"
  setup_macos "$*"
  install_runtimes "$*"
  install_npm "$*"
  on_finish "$*"
}

main "$*"
