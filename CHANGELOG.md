# Changelog

What changed in how these dotfiles work, newest first and grouped by day. Docs, demo recordings and other internal changes are left out.

Changes before 24 November 2026 are in the [commit history](https://github.com/ryck/dotfiles/commits/8fa2ada~1).

## 2026-12-31

### Added

- dust, `du` as a tree with size bars, and axel, a download accelerator.

### Changed

- fzf lists files and folders with fd (`Ctrl-T`, `Alt-C` and its path completion): dotfiles included, `.git` and `.gitignore`d files left out.
- fzf previews what you're picking: files on `Ctrl-T` (Markdown with `glow`, the rest with `bat`, via the new `fzf-preview`), folder trees with `eza` on `Alt-C`, and folder contents when `Tab` completes `cd`. `Ctrl-/` hides or shows the preview.

## 2026-12-26

### Added

- `scripts/macos.sh` also sets the Finder sidebar (shown, Tags collapsed) and which drives appear on the Desktop: external drives and removable media, not the internal disk.

## 2026-12-24

### Added

- ffmpeg, for converting, recording and streaming audio and video.
- Spotify.

## 2026-12-22

### Changed

- mise's global Node and pnpm follow the latest stable release, like Python and Go, instead of Node LTS and pnpm 12.x. Projects pin older versions in their own files.

## 2026-12-21

### Added

- `scripts/macos.sh` applies optional macOS settings, offered by `bootstrap`: the Globe key, Spotlight's `⌘Space` and Dictation's shortcut freed for tinycast, faster key repeat, no smart quotes, dashes or autocorrect, Finder in list view with extensions, path and status bars, an auto-hiding Dock, Spaces in a fixed order, a top-right hot corner that locks the screen, and screenshots in `~/Pictures/Screenshots`.

### Removed

- Rectangle from the Brewfile, since tinycast snaps windows.

## 2026-12-19

### Added

- `~/.docker/config.json` is seeded, so `docker compose` and `docker buildx` find Homebrew's plugins and registry logins go to the macOS Keychain.
- `bootstrap` asks for your Git name and email when `~/.gitlocal` doesn't have them.
- `rex-app`, a terminal multiplexer with persistent sessions, in the Brewfile.
- `AGENTS.md` lists the shell settings that trip up coding agents: `noclobber`, `rm`/`cp`/`mv -i`, `ls`/`cat`/`cd` swapped for eza, bat and zoxide, global aliases and pagers.

### Changed

- Colima runs containers instead of Docker Desktop, with Homebrew's `docker`, `docker-compose`, `docker-buildx` and `docker-credential-helper`.
- `brew bundle` only installs what's missing and leaves upgrades to `update` (`HOMEBREW_BUNDLE_NO_UPGRADE`).

### Removed

- Rancher Desktop's `~/.rd/bin` from `PATH`.

## 2026-12-01

### Added

- CI runs `./install` in an empty home folder, and Dependabot checks monthly for a new Dotbot release.

### Changed

- `term` opens Ghostty instead of iTerm.
- Dotbot is updated from 1.19.0 to 1.24.1, so `./install` prints only what it changes.
- mise manages pnpm (latest 12.x) instead of Homebrew, and login shells find mise's tools.

### Removed

- `wifi-password` from the Brewfile, as it no longer works.

### Fixed

- `ls` with a folder or file (`ls src`) lists it, instead of failing with an invalid `--hyperlink` value.

## 2026-11-30

### Added

- `fancy-ctrl-z` plugin: `Ctrl-Z` on an empty prompt returns to the suspended app. ([ad99e0a](https://github.com/ryck/dotfiles/commit/ad99e0a))
- `gitignore` plugin: `gi node > .gitignore` writes a template from gitignore.io. ([ad99e0a](https://github.com/ryck/dotfiles/commit/ad99e0a))
- CI lints the shell scripts with ShellCheck. ([aa82c0c](https://github.com/ryck/dotfiles/commit/aa82c0c))

### Changed

- `update` ends with a ✓/✗ summary of each step, and exits 1 if one fails. ([223dd5a](https://github.com/ryck/dotfiles/commit/223dd5a))
- `update` upgrades Homebrew packages without asking. ([9657385](https://github.com/ryck/dotfiles/commit/9657385))
- The prompt uses Starship's full Nerd Font preset and hides the Docker context. ([6020d9c](https://github.com/ryck/dotfiles/commit/6020d9c))

### Fixed

- `git-upstream` checks out the branch, and stops if that fails, instead of merging upstream into the current branch. ([4c259da](https://github.com/ryck/dotfiles/commit/4c259da))
- `gz` works on filenames with spaces. ([4c259da](https://github.com/ryck/dotfiles/commit/4c259da))
- fzf-tab loads before autosuggestions and syntax highlighting, as its README asks. ([0849cd1](https://github.com/ryck/dotfiles/commit/0849cd1))

## 2026-11-27

### Changed

- The prompt uses Starship's defaults, shows lines added and removed, and has Nerd Font icons. ([b4402e6](https://github.com/ryck/dotfiles/commit/b4402e6), [7c0943c](https://github.com/ryck/dotfiles/commit/7c0943c))
- The prompt hides the AWS and gcloud profiles. ([db0bffc](https://github.com/ryck/dotfiles/commit/db0bffc), [d3573b5](https://github.com/ryck/dotfiles/commit/d3573b5))

### Removed

- Unused Homebrew formulae, casks and taps, and every App Store app. ([4a6f4cb](https://github.com/ryck/dotfiles/commit/4a6f4cb), [adfbdaf](https://github.com/ryck/dotfiles/commit/adfbdaf))
- The whosthere config and the Zed seed. ([adfbdaf](https://github.com/ryck/dotfiles/commit/adfbdaf))

## 2026-11-26

### Added

- `Enter` on an empty prompt in a git repo runs `gst -u .`. ([77df858](https://github.com/ryck/dotfiles/commit/77df858))

### Changed

- The prompt is Starship instead of Spaceship. ([9a07df4](https://github.com/ryck/dotfiles/commit/9a07df4))

## 2026-11-25

### Added

- `git-commit`, `magic-enter` and `aliases` plugins. ([6de47eb](https://github.com/ryck/dotfiles/commit/6de47eb))
- pnpm aliases plugin. ([da64046](https://github.com/ryck/dotfiles/commit/da64046))
- `Brewfile.md`, which describes every Homebrew package. ([53a84da](https://github.com/ryck/dotfiles/commit/53a84da))

### Removed

- yarn and bun. ([e82a3bf](https://github.com/ryck/dotfiles/commit/e82a3bf), [02d6423](https://github.com/ryck/dotfiles/commit/02d6423))
- Unused apps and taps, and the GlobalProtect VPN scripts. ([734d6fd](https://github.com/ryck/dotfiles/commit/734d6fd), [6c5630e](https://github.com/ryck/dotfiles/commit/6c5630e))

## 2026-11-24

### Added

- mise manages Node, Python and Go, and `update` upgrades them. ([1a76787](https://github.com/ryck/dotfiles/commit/1a76787), [c3e581c](https://github.com/ryck/dotfiles/commit/c3e581c))
- `brew-usage` finds rarely used Homebrew packages. ([887a520](https://github.com/ryck/dotfiles/commit/887a520))
- `dirhistory`, `copypath`, `copyfile`, `copybuffer` and `uv` plugins. ([e018073](https://github.com/ryck/dotfiles/commit/e018073), [1bbad7e](https://github.com/ryck/dotfiles/commit/1bbad7e))

### Changed

- zgenom loads the plugins. ([9adec37](https://github.com/ryck/dotfiles/commit/9adec37))
- `~/.config` is a real folder, with one link per app. ([8fa2ada](https://github.com/ryck/dotfiles/commit/8fa2ada))
- The Brewfile was rebuilt from what's installed. ([5b5b284](https://github.com/ryck/dotfiles/commit/5b5b284))
- you-should-use replaces alias-tips, and fast-syntax-highlighting replaces zsh-syntax-highlighting. ([1bbad7e](https://github.com/ryck/dotfiles/commit/1bbad7e))
- `$EDITOR` is VS Code, with a terminal editor as fallback. ([2c44b26](https://github.com/ryck/dotfiles/commit/2c44b26), [5fe1886](https://github.com/ryck/dotfiles/commit/5fe1886))

### Removed

- The yarn, gpg-agent, ssh-agent, codex and node plugins, for a faster startup. ([0c1b0b8](https://github.com/ryck/dotfiles/commit/0c1b0b8), [e338236](https://github.com/ryck/dotfiles/commit/e338236))
- `trash` and the `rm=trash` alias. ([39c2349](https://github.com/ryck/dotfiles/commit/39c2349))
