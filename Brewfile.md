# Brewfile

The [`Brewfile`](./Brewfile) lists every Homebrew formula, cask and Mac App Store app this Mac should have. [Homebrew Bundle](https://docs.brew.sh/Brew-Bundle-and-Brewfile) reads it, so one command sets up a new machine.

> [!WARNING]
> This is my list, not a recommended one: `brew bundle` installs every line, about 80 apps and tools, and the taps are marked trusted. Read it and remove what you don't want before you run it on your Mac.

## How to use it

```sh
brew bundle check     # show what's missing
brew bundle           # install everything missing, without upgrading the rest
brew bundle cleanup   # list installed packages that aren't in the Brewfile
brew bundle cleanup --force   # uninstall them
```

Run these from the repo root, or pass `--file ~/.dotfiles/Brewfile` from anywhere.

- **New Mac:** [`scripts/bootstrap.sh`](./scripts/bootstrap.sh) runs `brew bundle` for you.
- **Add a package:** `brew install <name>`, then add a `brew "<name>"` or `cask "<name>"` line to the right section.
- **Remove a package:** delete its line, then run `brew bundle cleanup --force`.
- **Find unused packages:** [`brew-usage`](./bin/brew-usage) lists installed packages by when you last used them.
- **Third-party taps** are marked `trusted: true` so Homebrew doesn't warn about them.

## Taps

| Tap | Provides |
| --- | --- |
| [sinelaw/fresh](https://github.com/sinelaw/fresh) | `fresh` |
| [taylorwilsdon/tap](https://github.com/taylorwilsdon/reclaimed) | `reclaimed` |

## Shell & core

| Package | Description |
| --- | --- |
| [git](https://git-scm.com) | Version control |
| [zsh](https://www.zsh.org/) | The shell |
| [zsh-completions](https://github.com/zsh-users/zsh-completions) | Extra completion definitions for zsh |
| [tmux](https://tmux.github.io/) | Terminal multiplexer |
| [neovim](https://neovim.io/) | Vim-based editor |
| [coreutils](https://www.gnu.org/software/coreutils/) | GNU file, shell and text utilities |
| [wget](https://www.gnu.org/software/wget/) | Download files from the web |
| [gh](https://cli.github.com/) | GitHub CLI |

## Modern CLI tools

| Package | Description |
| --- | --- |
| [eza](https://eza.rocks) | Better `ls` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | Better `cd` (jump to frequent directories) |
| [fzf](https://junegunn.github.io/fzf/) | Fuzzy finder |
| [atuin](https://atuin.sh/) | Searchable, synced shell history (`Ctrl-R`) |
| [starship](https://starship.rs/) | Fast shell prompt (see [`config/starship`](./config/starship/starship.toml)) |
| [hyperfine](https://github.com/sharkdp/hyperfine) | Command-line benchmarking |
| [bat](https://github.com/sharkdp/bat) | Better `cat` with syntax highlighting |
| [git-delta](https://dandavison.github.io/delta/) | Better `git diff` |
| [lazygit](https://github.com/jesseduffield/lazygit) | Git TUI |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | Better `grep` |
| [fd](https://github.com/sharkdp/fd) | Better `find` |
| [jq](https://jqlang.github.io/jq/) | JSON processor |
| [yq](https://github.com/mikefarah/yq) | YAML, XML and CSV processor |
| [btop](https://github.com/aristocratos/btop) | Better `top` |
| [tealdeer](https://tealdeer-rs.github.io/tealdeer/) | Fast `tldr` client (short command examples) |
| [glow](https://github.com/charmbracelet/glow) | Render Markdown in the terminal |
| [yazi](https://yazi-rs.github.io) | Terminal file manager |
| [direnv](https://direnv.net/) | Per-directory environment variables |
| [ncdu](https://dev.yorhel.nl/ncdu) | Disk usage explorer |
| [dust](https://github.com/bootandy/dust) | `du` as a tree with size bars |
| [fastfetch](https://github.com/fastfetch-cli/fastfetch) | System info |
| [prettyping](https://denilsonsa.github.io/prettyping/) | Nicer `ping` output |
| [axel](https://github.com/axel-download-accelerator/axel) | Download accelerator: fetches a file over several connections |
| [ffmpeg](https://ffmpeg.org/) | Convert, record and stream audio and video |
| [fresh](https://github.com/sinelaw/fresh) | Terminal text editor, the `$EDITOR` fallback |
| [reclaimed](https://github.com/taylorwilsdon/reclaimed) | Disk usage analyzer with iCloud support |

## Runtimes & dev tools

| Package | Description |
| --- | --- |
| [mise](https://mise.jdx.dev/) | Node, Python, Go and pnpm versions (see [`config/mise`](./config/mise/config.toml)) |
| [uv](https://docs.astral.sh/uv/) | Fast Python package and tool manager |
| [rust](https://www.rust-lang.org/) | Rust compiler and Cargo |
| [tailwindcss](https://tailwindcss.com) | Tailwind CSS CLI |
| [watchman](https://meta.github.io/watchman/) | File watching for Jest and React Native |
| [cocoapods](https://cocoapods.org/) | iOS/macOS dependency manager |
| [cfssl](https://cfssl.org/) | Cloudflare's TLS/PKI toolkit |
| [pygments](https://pygments.org/) | Syntax highlighter (`pygmentize`) |
| [colima](https://github.com/abiosoft/colima) | Runs Docker in a lightweight VM, instead of Docker Desktop (`colima start`) |
| [docker](https://docs.docker.com/engine/reference/commandline/cli/) | `docker` CLI |
| [docker-compose](https://docs.docker.com/compose/) | `docker compose`, found through [`seed/.docker/config.json`](./seed/.docker/config.json) |
| [docker-buildx](https://docs.docker.com/build/) | `docker buildx` |
| [docker-credential-helper](https://github.com/docker/docker-credential-helpers) | Keeps registry logins in the macOS Keychain |

## Fonts

| Cask | Description |
| --- | --- |
| [font-fira-code](https://github.com/tonsky/FiraCode) | Fira Code, monospace font with ligatures |
| [font-fira-code-nerd-font](https://github.com/ryanoasis/nerd-fonts) | Fira Code with Nerd Font icons |
| [font-hasklug-nerd-font](https://github.com/ryanoasis/nerd-fonts) | Hasklig with Nerd Font icons |
| [font-jetbrains-mono](https://www.jetbrains.com/lp/mono) | JetBrains Mono |

## Utils

| Cask | Description |
| --- | --- |
| [pearcleaner](https://itsalin.com/appInfo/?id=pearcleaner) | Uninstall apps and their leftover files |
| [gpg-suite](https://gpgtools.org/) | GPG keys and agent (signs git commits) |
| [dropbox](https://www.dropbox.com/) | Cloud storage |
| [the-unarchiver](https://theunarchiver.com/) | Open any archive format |
| [syntax-highlight](https://github.com/sbarex/SourceCodeSyntaxHighlight) | Quick Look previews for source code |
| [imageoptim](https://imageoptim.com/mac) | Shrink image file sizes |
| [vorssaint](https://github.com/vorssaint/vorssaint-utils) | Menu bar keep-awake, system monitor and volume mixer |
| [tinycast](https://tinycast.dev/) | App launcher and window snapping |

## Media

| Cask | Description |
| --- | --- |
| [iina](https://iina.io/) | Modern macOS media player |
| [spotify](https://www.spotify.com/) | Music streaming |

## Terminals & editors

| Cask | Description |
| --- | --- |
| [ghostty](https://ghostty.org/) | GPU-accelerated terminal (main terminal, see [`config/ghostty`](./config/ghostty/config)) |
| [iterm2](https://iterm2.com/) | Terminal emulator |
| [rex-app](https://www.superlogical.com/rex) | Terminal multiplexer with persistent sessions |
| [visual-studio-code](https://code.visualstudio.com/) | Code editor, the `$EDITOR` |

## Development

| Cask | Description |
| --- | --- |
| [github](https://desktop.github.com/) | GitHub Desktop |
| [android-platform-tools](https://developer.android.com/tools/releases/platform-tools) | `adb` and `fastboot` |
| [zulu@17](https://www.azul.com/downloads/) | OpenJDK 17 (used as `JAVA_HOME`) |
| [yaak](https://yaak.app/) | REST, GraphQL and gRPC client |
| [figma](https://www.figma.com/) | Design tool |

## Agents

| Cask | Description |
| --- | --- |
| [claude-code](https://claude.com/product/claude-code) | Claude coding agent in the terminal |
| [copilot-cli](https://docs.github.com/en/copilot/concepts/agents/about-copilot-cli) | GitHub Copilot agent in the terminal |

## Desktop applications

| Cask | Description |
| --- | --- |
| [google-chrome](https://www.google.com/chrome/) | Web browser |
| [firefox](https://www.mozilla.org/firefox/) | Web browser |
| [slack](https://slack.com/) | Team chat |
| [discord](https://discord.com/) | Voice and text chat |
| [telegram](https://macos.telegram.org/) | Messaging |
| [whatsapp](https://www.whatsapp.com/) | Messaging |
| [zoom](https://www.zoom.us/) | Video calls |
| [notion](https://www.notion.com/) | Notes and docs |
