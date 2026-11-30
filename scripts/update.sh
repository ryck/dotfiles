#!/usr/bin/env bash

# Get System Updates, update NPM packages and dotfiles
# Source: https://github.com/sapegin/dotfiles/blob/master/setup/update.sh

trap on_error SIGTERM

e='\033'
RESET="${e}[0m"
BOLD="${e}[1m"
CYAN="${e}[0;96m"
RED="${e}[0;91m"
GREEN="${e}[0;92m"

_exists() {
  command -v "$1" > /dev/null 2>&1
}

# Success reporter
info() {
  echo -e "${CYAN}${*}${RESET}"
}

# Error reporter
error() {
  echo -e "${RED}${*}${RESET}"
}

# Success reporter
success() {
  echo -e "${GREEN}${*}${RESET}"
}

# Format a duration in seconds (75 -> 1m 15s)
duration() {
  if (( $1 >= 60 )); then
    echo "$(($1 / 60))m $(($1 % 60))s"
  else
    echo "${1}s"
  fi
}

# Run a step, then record its result and time for the summary
SUMMARY=()
FAILED=0

run_step() {
  local name=$1 start=$SECONDS code=0 line
  shift

  # In a subshell, so a step can't change directory or exit for the others
  ( "$@" ) || code=$?
  echo

  line=$(printf '%-10s %7s' "$name" "$(duration $((SECONDS - start)))")
  if (( code == 0 )); then
    SUMMARY+=("${GREEN}✓${RESET} ${line}")
  else
    SUMMARY+=("${RED}✗${RESET} ${line}   ${RED}exit ${code}${RESET}")
    FAILED=$((FAILED + 1))
  fi
}

# Set directory
export DOTFILES=${1:-"$HOME/.dotfiles"}

on_start() {
  info '           __        __   ____ _  __            '
  info '      ____/ /____   / /_ / __/(_)/ /___   _____ '
  info '     / __  // __ \ / __// /_ / // // _ \ / ___/ '
  info '  _ / /_/ // /_/ // /_ / __// // //  __/(__  )  '
  info ' (_)\__,_/ \____/ \__//_/  /_//_/ \___//____/   '
  info '                                                '
  info '                     by @ryck                  '
  info '                                                '
}

update_dotfiles() {
  info "Updating dotfiles..."

  cd "$DOTFILES" || return

  # Never pull over local edits: commit them, or move machine-specific
  # settings to ~/.zshlocal, ~/.gitlocal or custom/
  if [[ -n "$(git status --porcelain --untracked-files=no)" ]]; then
    error "You have uncommitted changes in $DOTFILES:"
    git status --short --untracked-files=no
    error "Commit or stash them, then run update again."
    return 1
  fi

  git pull --rebase --autostash origin master && ./install --except shell
}

update_zgenom() {
  info "Updating zgenom and Zsh plugins..."

  local zgenom_source="${HOME}/.zgenom/zgenom.zsh"

  if [[ ! -f "$zgenom_source" ]]; then
    "$DOTFILES/scripts/zgenom.sh" || return
  fi

  zsh -c 'source "${HOME}/.zgenom/zgenom.zsh" && zgenom selfupdate && zgenom update'
}

update_mise() {
  info "Updating mise runtimes..."

  mise upgrade
}

update_brew() {
  info "Updating Homebrew..."

  # Run all three even if one fails, but report the failure
  local code=0
  brew update || code=$?
  brew upgrade --yes || code=$?
  brew cleanup || code=$?
  return "$code"
}

update_apt() {
  info "Updating Ubuntu and installed packages..."

  sudo apt update &&
    sudo apt upgrade -y &&
    sudo apt autoremove -y &&
    sudo apt autoclean -y
}

on_finish() {
  echo -e "${BOLD}Summary${RESET}"
  printf '%b\n' "${SUMMARY[@]}"
  echo

  if (( FAILED > 0 )); then
    error "${FAILED} of ${#SUMMARY[@]} steps failed. Scroll up for the details."
    exit 1
  fi

  success "Happy Coding!"
}

on_error() {
  error "Wow... Something serious happened!"
  error "Though, I don't know what really happened :("
  exit 1
}

main() {
  echo "Before we proceed, please type your sudo password:"
  sudo -v

  on_start "$*"
  run_step dotfiles update_dotfiles
  run_step zgenom update_zgenom
  _exists brew && run_step brew update_brew
  _exists mise && run_step mise update_mise
  _exists apt && run_step apt update_apt
  on_finish
}

main "$*"
