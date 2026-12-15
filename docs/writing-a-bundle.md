# Writing a bundle

A bundle is a folder in `bundles/` named after the app it sets up. `dots install <name>`
installs its packages, links its config files and runs its install hook.
[GLOSSARY.md](../GLOSSARY.md) defines the terms used here.

## Layout

```
bundles/<name>/
  bundle.sh       what to install, on which OS, and the hooks
  home/           linked into $HOME on every OS
  home.macos/     linked into $HOME on macOS only
  home.arch/      linked into $HOME on Linux only
  system/         linked into / with sudo (also system.macos/, system.arch/)
```

Only `bundle.sh` is required. Files keep their path relative to `$HOME` (or `/`), so
`home/.config/foo/config.toml` lands at `~/.config/foo/config.toml`.

## bundle.sh

Start the file with a comment: what the bundle sets up, its keys, and how to change it. That
comment is the bundle's documentation; the README table links to it.

```bash
# foo: one line on what this sets up.
# Keys, files worth knowing, and how to change them.

DESCRIPTION="One line, shown by dots list and in the README table"
OS=(arch macos)             # leave out to support every OS
PACKAGES_ARCH=(foo)         # pacman
PACKAGES_AUR=(foo-bin)      # AUR (yay or paru)
PACKAGES_BREW=(foo)         # Homebrew formulae; tap/name taps automatically
PACKAGES_CASK=(foo-app)     # Homebrew casks
DEPENDS=(zsh)               # bundles installed first
CONFLICTS=(bar)             # bundles that can't be installed alongside this one
REPLACE=(.config/foo)       # back up an existing real dir and link the bundle's dir whole
NOFOLD=(.config/foo)        # never link this dir whole: the app writes its own files there

on_install() { …; }         # after packages and links
on_remove()  { …; }         # before the links are removed
```

Packages already installed are left alone: Homebrew installs run without upgrading and adopt
apps already in `/Applications`; on Omarchy they go through `omarchy pkg add`, elsewhere
`pacman -S --needed` and yay/paru. So a bundle can list a package that Omarchy (or the user)
already installed.

After adding a bundle or changing its `DESCRIPTION`, run `tools/bundle-table` to update the
README.

### Both systems

If the app exists on macOS and Linux, support both: shared config in `home/`, OS-specific files
in `home.macos/` / `home.arch/`, and packages for each. Only Omarchy-specific bundles (Hyprland,
Omarchy theming) should check for Omarchy; use `is_omarchy` in hooks.

### Hooks

Hooks run in the `dots` script with `set -euo pipefail`, on macOS's bash 3.2: no associative
arrays, `mapfile` or `${var,,}`. Available to hooks:

| Name | What it is |
|---|---|
| `$DOT_OS` | `macos` or `arch` |
| `$BUNDLE_DIR` | this bundle's folder in the repo |
| `$STATE_DIR` | `~/.local/state/dots`, for markers like "already done once" |
| `step`, `info`, `ok`, `warn`, `die` | output in the `dots` style |
| `interactive` | true when a person can answer prompts (not CI, not piped) |
| `is_omarchy` | true on Omarchy |
| `mise_install tool@version` | install a tool with mise |
| `hypr_reload` | reload Hyprland and report config errors |

Hooks must be safe to re-run: `dots install` on an installed bundle runs them again.

## Aliases

A bundle's shell aliases and functions go in `home/.config/zsh/aliases/<bundle>.zsh` (or under
`home.macos/` / `home.arch/` if they only make sense on one OS). The zsh bundle sources every file
in that folder, so a bundle's aliases exist exactly when it's installed. Define only aliases and
functions there, no side effects.

## Profiles

A profile is a file in `profiles/` listing bundles, one per line (`#` comments allowed).
`dots install @<name>` installs them all. Add a new bundle to the profiles that should get it;
`tests/run profiles` checks every name exists and supports that profile's OS.

## Linking

Links work like GNU Stow:

- A missing target gets one link for the whole folder (a **fold**).
- An existing real folder is merged into: its children are linked one by one.
- An existing real file is backed up, then linked.
- When two bundles share a folder, the folded link is split into per-child links.
- Folders in `NOFOLD` are never folded. Use it when the app writes its own files (plugins,
  state, generated settings) next to the tracked config, or they end up in the repo.
- System trees never fold.

Backups go to `~/.local/state/dots/backups/<timestamp>/`.

## Theming

Bundles use the terminal's colors: named ANSI colors or a `terminal`/`ansi` theme. On Omarchy, an
app that can't follow the terminal gets a **themed template** in
`home.arch/.config/omarchy/themed/<app>.toml.tpl`, which Omarchy renders on every theme change. Its
macOS fallback is rendered from the same template:

```bash
tools/render-theme tools/catppuccin-macchiato.colors.toml <template.tpl> <out>
```

## Hyprland drop-ins

Hyprland config goes in `home.arch/.config/hypr/dot.d/<bundle>.lua`. Linking such a bundle adds a
small loader block (`>>> dot: drop-ins`) to the end of `~/.config/hypr/hyprland.lua` once, so
Omarchy's own files stay untouched. Drop-ins load after Omarchy's defaults and `bindings.lua`, so
they win; to replace a binding, `hl.unbind(...)` it first. Hooks call `hypr_reload`. If
`omarchy refresh hyprland` resets the file, `dots status` reports it and `dots link` restores it.

## Secrets and personal data

Nothing personal goes in a bundle: no names, emails, usernames, API keys, employer names or
absolute home paths. Use `~` or `$HOME`. API keys go in `.env` at the repo root (gitignored);
git identities are local (`git-identity`).

## Tests

```bash
tests/run              # everything
tests/run macos        # one group: syntax | themes | docs | profiles | macos | arch | karabiner
```

They need no Mac or Omarchy: besides syntax and docs checks, they install every bundle into a
sandbox home as macOS and as Arch (package managers and OS commands stubbed), then check that
everything is linked, that no app-written file lands in the repo, and that `dots remove` cleans
up.

The tests need bash 4+, zsh, Python 3.11+, Lua 5.4 and npm. On a Mac, run them in a container:

```bash
docker run --rm -v "$PWD":/src:ro ubuntu:24.04 bash -c '
  apt-get update -qq && apt-get install -y -qq zsh lua5.4 python3 git nodejs npm jq >/dev/null
  cp -r /src /dots && cd /dots && git config --global --add safe.directory /dots && tests/run'
```

GitHub Actions runs them on every push (`checks`) and does a real install on a macOS runner when
`dots`, `bundles/` or `tests/` change (`macos`).
