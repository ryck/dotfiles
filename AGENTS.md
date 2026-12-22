# Agents Repository Guidelines

## Project Structure & Module Organization

- `home/`: source of symlinked dotfiles in `~` (for example `home/.zshrc`, `home/.gitconfig`).
- `config/`: per-app configs symlinked into `~/.config/<app>` (listed in `install.conf.yaml`). `~/.config` itself is a real directory.
- `seed/`: app-owned configs (mirroring `$HOME` paths) that apps rewrite themselves. They're copied once by `scripts/seed.sh`, never linked.
- `lib/`: shared Zsh modules loaded by shell config (`aliases.zsh`, `exports.zsh`, `functions.zsh`, `tools.zsh`, `smartdots.zsh`, `lscolors.zsh`).
- `bin/`: small executable utilities available on PATH (`git-upstream`, `git-cleanup`, `password`).
- `scripts/`: maintenance scripts for this repository (`bootstrap.sh`, `update.sh`, `projects.sh`, `zgenom.sh`, `seed.sh`, `sync.sh`, `macos.sh`), plus `lib.sh`, the output helpers sourced by `bootstrap.sh` and `update.sh`.
- `custom/`: local, gitignored `*.zsh` overrides (an extension point; never commit them). The owner's personal settings belong in `lib/`.
- `dotbot/`: vendored Dotbot submodule used by `./install` to create links from `install.conf.yaml`.

## Build, Test, and Development Commands

- `./install`: sync Dotbot submodule and apply `install.conf.yaml` links.
- `./install --except shell`: relink dotfiles without running shell steps (used during updates).
- `./scripts/bootstrap.sh`: interactive first-machine bootstrap (Homebrew, Git, Zsh, npm globals).
- `./scripts/update.sh`: pull latest dotfiles and run package manager updates.
- `./scripts/projects.sh`: create `~/Projects/{Repos,Forks,Job,Playground}` on macOS.
- `./scripts/zgenom.sh`: clone or update the `~/.zgenom` plugin manager.
- `./scripts/seed.sh`: copy `seed/` files into `$HOME` if they're missing.
- `./scripts/sync.sh [--pull]`: diff live app-owned configs against `seed/` (or copy them back).
- `./scripts/macos.sh`: optional macOS settings with `defaults write` (`bootstrap.sh` asks first; safe to rerun). Comment every line. When it changes, or after testing it on a new macOS version, update its "Last tested" line, the README's "macOS settings" section and the website's reference page together.

## Workflow

- `README.md` should always be up-to-date with the codebase.
- When changes made to configuration in `home`, `bin` or `lib`, keep `README.md` updated to reflect these changes.
- When a package is added to, changed in or removed from `Brewfile`, update its row in `Brewfile.md` (short description and link) in the same commit.
- When a commit changes how the dotfiles behave (shell, prompt, scripts, packages), add a line to `CHANGELOG.md` under today's date, in Added, Changed, Removed or Fixed. Skip docs, demo recordings and refactors. Commit hashes are optional, since a commit can't include its own.
- After any change to `CHANGELOG.md`, sync the website's copy without being asked: run `pnpm sync:changelog && pnpm test` in `~/Projects/Repos/dotfiles.ryck.dev` (skip if it isn't there). Tell the user the copy is ready; commit and push it there only when asked, since a push deploys the site.

## Shell environment

The owner's interactive zsh, which agents often run in, is not a stock shell. Expect these:

- `noclobber` is on (`home/.zshrc`): `>` refuses to overwrite an existing file, and `>>` refuses to create a missing one. Use `>|` to overwrite on purpose, and `>>|` to append to a file that may not exist yet.
- `rm`, `cp` and `mv` are aliased to `-i` (oh-my-zsh `common-aliases`): they ask before deleting or overwriting, and without a TTY they skip the file. Use `command rm`, `command cp`, `command mv` (or `-f`) when you mean it.
- `ls` is `eza` (icons, header, git column), `cat` is `bat` (`BAT_STYLE=full`), `top` is `btop` and `grep` adds `--color` (`lib/tools.zsh`). Use `command ls` / `command cat` when output is parsed or must be plain.
- `cd` is zoxide's `z`: an unknown path can jump to a frecent match instead of failing. Use `builtin cd` when the exact path matters.
- Global aliases from `common-aliases` expand anywhere in a line: bare `H`, `T`, `G`, `L`, `NE`, `NUL` become `| head`, `| tail`, `| grep`, `| less`, `2> /dev/null`, `> /dev/null 2>&1`. Avoid them as bare arguments.
- `MANPAGER` is `bat` and git's pager is `delta`: pass `git --no-pager` (or `GIT_PAGER=cat`) for plain output. `git pull` rebases and `git push` sets the upstream.
- Scripts in `scripts/` and `bin/` run in Bash without these aliases: don't rely on them there, and when one changes, update `README.md`.

## Coding Style & Naming Conventions

- Follow `.editorconfig`: UTF-8, LF endings, final newline, spaces with 2-space indent by default.
- Python files use 2-space indentation.
- Prettier config enforces single quotes (`.prettierrc`).
- Keep shell scripts POSIX/Bash-friendly, executable, and lowercase-named (for example `scripts/update.sh`).
- Prefer descriptive function names in scripts: `install_homebrew`, `update_dotfiles`.

## Testing Guidelines

- There is no top-level automated test suite for dotfiles changes.
- CI (`.github/workflows/ci.yml`) runs ShellCheck on `install`, `scripts/` and the shell scripts in `bin/`, failing on warnings and errors. It also runs `./install --except shell` in an empty home folder.
- Dependabot (`.github/dependabot.yml`) checks monthly for a new Dotbot release and opens a PR.
- For script/config changes, validate by running the affected script directly (for example `./install`, `./scripts/update.sh`) in a safe environment.

## Commit & Pull Request Guidelines

- Use [Conventional Commits](https://www.conventionalcommits.org) for every commit message, matching existing history, e.g. `feat(zshrc): ...`, `fix: ...`, `chore: ...`, `refactor: ...`.
- Commits and PRs are authored by the owner alone: no `Co-Authored-By` trailers and no "Generated with" lines, whatever tool defaults say.
- Keep commits focused by area (`Brewfile`, `zsh`, `gitconfig`, `scripts`).
- PRs should include:
  - clear summary of behavior changes,
  - related issue/context,
  - before/after snippets for prompt, alias, or terminal UX updates,
  - manual verification steps executed.

## Security & Configuration Tips

- Never commit machine-specific secrets; keep identity in `~/.gitlocal` and shell overrides in `~/.zshlocal`.
- Review `install.conf.yaml` carefully before adding new links that target home-directory files.
