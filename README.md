# dots

Bundle-based dotfiles for Omarchy / Arch Linux and macOS. Each app is an
opt-in **bundle**: one command installs its packages, symlinks its config into
place, and runs any setup. Configs are symlinks, so this repo *is* the live
config: edit here, changes apply immediately.

Themes: on Omarchy, bundles follow the Omarchy theme; on macOS they default to Catppuccin
Macchiato. Clone it anywhere (`~/dots` below): `dots` links itself to `~/.local/bin/dots`, and
everything that needs the repo's location reads it from that link (`dots cd`, or `$DOTFILES_PATH`
in zsh). After moving the repo, run `<new path>/dots link` once.

**Omarchy**

```bash
git clone https://github.com/dadigu/dots ~/dots
~/dots/dots setup                    # nothing to do on Omarchy yet
~/dots/dots install keyboard git zsh # first run also links ~/.local/bin/dots
```

**macOS** (`git` asks to install the Command Line Tools the first time)

```bash
git clone https://github.com/dadigu/dots ~/dots
~/dots/dots setup                    # Command Line Tools + Homebrew
~/dots/dots install zsh git nvim
```

`dots` runs on the bash macOS ships (3.2), so nothing else is needed first.

## Commands

| Command | What it does |
|---|---|
| `dots setup` | Prepare a fresh machine (`setup/<os>.sh`; macOS: Command Line Tools, Homebrew) |
| `dots list` | Show bundles (● = installed) |
| `dots install <bundle>…` | Install packages, link config, run setup (pulls in dependencies) |
| `dots link [bundle]…` | (Re)create symlinks only, e.g. after adding a file to a bundle |
| `dots remove <bundle>…` | Run teardown and remove symlinks (packages are left installed) |
| `dots status` | Check that installed bundles are fully linked |

Anything replaced during linking is moved to `~/.local/state/dots/backups/<timestamp>/`.

## Tests

```bash
tests/run              # everything
tests/run macos        # one group: syntax | themes | macos | arch | karabiner
```

No Mac or Omarchy needed: besides syntax checks, it installs every bundle into a sandbox home as
macOS (`DOTS_OS=macos`, with Homebrew and other macOS commands stubbed) and as Arch, then checks
that everything is linked, that no app-written file ends up in the repo, and that `dots remove`
cleans up. GitHub Actions runs it on every push (`checks`), and does a real install on a macOS
runner when `dots`, `bundles/` or `tests/` change (`macos`; also runnable by hand).

## Bundle layout

```
bundles/<name>/
  bundle.sh        metadata + hooks
  home/            → symlinked into $HOME on every OS
  home.arch/       → $HOME, Arch/Omarchy only      (home.macos/ for macOS)
  system/          → symlinked into / with sudo    (system.arch/, system.macos/)
```

`bundle.sh`:

```bash
DESCRIPTION="One line shown in dots list"
OS=(arch macos)            # omit = all
PACKAGES_ARCH=(neovim)     # also PACKAGES_AUR, PACKAGES_BREW, PACKAGES_CASK
DEPENDS=(zsh)              # bundles installed first
CONFLICTS=(other)          # refuse to install alongside these
REPLACE=(.config/nvim)     # back up an existing real dir and link it whole
NOFOLD=(.config/superfile) # never link this dir whole (the app writes its own files there)

on_install() { …; }        # after packages + links
on_remove()  { …; }        # before links are removed
```

Linking works like GNU Stow: a missing target gets one symlink for the whole
directory; an existing real directory is merged into (its children are linked);
when two bundles share a directory, the folded link is split into per-child links
automatically. System trees are never folded.

### Hyprland drop-ins

Bundles add Hyprland config as `home.arch/.config/hypr/dot.d/<bundle>.lua`. Linking such a
bundle adds a small loader block (`>>> dot: drop-ins`) to the end of
`~/.config/hypr/hyprland.lua` once, so Omarchy's own user files stay untouched. Drop-ins load
after Omarchy's defaults and your `bindings.lua`, so they win; to replace a binding,
`hl.unbind(...)` it first, then `o.bind(...)`. Hooks call `hypr_reload` to apply and check for
config errors. If `omarchy refresh hyprland` resets the file, `dots status` reports the missing
loader and `dots link` restores it.

## Bundles

### git
Global git config, delta as pager, and the GitHub CLI (`gh auth login` + `gh auth setup-git`).
The tracked config contains **no names or emails**. Identities are local, managed by `git-identity`:

```bash
git-identity              # list identities
git-identity setup        # wizard: default + any number of folders
git-identity add ~/Work/acme   # every repo under ~/Work/acme/ uses this identity
git-identity which        # identity in effect here
```

They're stored in `~/.config/git/identities/` and `~/.config/git/identity` (generated and
included by the config via `includeIf "gitdir:…"`).

### zsh
zsh as login shell with autosuggestions, syntax highlighting, vi-mode, fzf, zoxide (`cd`),
starship and mise. Config lives in `~/.config/zsh` (`ZDOTDIR`). History and caches are kept
in `~/.local/state/zsh` and `~/.cache/zsh`, outside the repo.

- `aliases/*.zsh`: always on (small core)
- `parked/*.zsh`: everything else, off until enabled. `parked` browses them with fzf
  (preview, Enter toggles); `parked enable <name>` works too. Enabled names are saved in
  `parked/enabled`. Includes Omarchy's bash helpers (`compress`, `iso2sd`, herdr layouts, …),
  which run through bash so they track Omarchy updates.
- `os/arch.zsh`, `os/macos.zsh`: per-OS env, plugin paths and completions.

### nvim
LazyVim config, shared between Linux and macOS.
- **On Omarchy** it follows the system theme. `lua/plugins/theme.lua` is linked to Omarchy's
  current theme at install time (gitignored). `lua/plugins/omarchy.lua` loads Omarchy's theme
  plugins, live theme reload and transparent statusline straight from the `omarchy-nvim`
  package, plus its clipboard provider for herdr/tmux/SSH and its transparency.
- **Elsewhere** it falls back to Catppuccin Macchiato (transparent).
- Inside herdr, `Ctrl+h/j/k/l` moves across nvim splits and herdr panes (`herdr-splits.nvim`).

### herdr
herdr config (prefix `Ctrl+Space`, herdr's default bindings plus a few overrides) with the
`terminal` theme, so it follows Omarchy's colors. Installs the plugins herdr-splits
(`Ctrl+h/j/k/l` across herdr panes and nvim splits), sessionizer (`prefix+f`, needs bun) and
reviewr (`prefix+i`). Only `config.toml` is linked; plugins live in `~/.config/herdr/plugins`.
Help with all bindings: `prefix+?`.

### ghostty
Ghostty as the default terminal and CaskaydiaCove Nerd Font Mono as the system monospace font
(set with `omarchy font set`). On Omarchy, `~/.config/ghostty/config` stays Omarchy's file (theme,
font, size, which Omarchy's commands edit in place); our settings are in `dots.conf`, included
from it. On macOS the bundle provides the whole config (`home.macos/`).

### starship
Two-line prompt: path and git status, then `❯` (`N` in vi normal mode), with command duration
on the right for anything over 3s. Uses named ANSI colors, so it follows the Omarchy theme.

### lazygit
Delta diffs (`|` cycles plain / line numbers / side-by-side), colors from the terminal theme, and
custom commands:
- `o` on a file: open it in nvim at the first change. `o` on a commit file: that commit's diff in
  diffview.nvim. `o` on a branch: its PR in the browser.
- `O` on a branch: create a PR (pick base + label). `Ctrl+g`: PR menu (create, open, gh-dash).
- `X`: fetch + prune, dry-run merge check against the selected branch.

### vicinae
[Vicinae](https://docs.vicinae.com) (Raycast-like launcher) on **Super+Space**; the Omarchy menu
moves to **Super+Alt+Space** (replacing Omarchy's apps menu there). **Alt+`** (the key below
Escape) opens clipboard history. Runs as the packaged `vicinae.service` user unit.

Made to look like part of Omarchy:
- **Theme:** `~/.config/omarchy/themed/vicinae.toml.tpl` is an Omarchy theme template, rendered
  from the current theme's colors on every `omarchy theme set`. Vicinae's `omarchy` theme links to
  the result, and a `theme-set` hook restarts Vicinae to load it.
- **Font:** `monospace`, which follows `omarchy font set` (a `font-set` hook restarts Vicinae).
- **Shape:** square corners and a 2px accent border, like the Omarchy menu (`dots.json`).

`~/.config/vicinae/settings.json` stays Vicinae's own file (its settings window, `Ctrl+,`,
rewrites it); the bundle only adds `dots.json` to its `imports` and sets the theme name.

### hypr
Personal Hyprland tweaks on top of Omarchy's defaults, in one drop-in (`dot.d/hypr.lua`):
- **Super+H/J/K/L** focus. **Super+Shift+H/J/K/L** moves a floating window 50px or swaps a tiled
  one (`hypr-move`). Super+left/right-drag moves/resizes with the mouse (Omarchy's).
- **Super+arrows** resize, tiled or floating (hold to repeat). Super+Shift+arrows still swap.
- **Super+Y** toggles the workspace between dwindle (splits) and **monocle** (one full-size
  window at a time, like yabai's stack); **Super+N/P** cycles windows (`hypr-cycle`: monocle's
  own cyclenext/cycleprev in monocle, focus next/previous elsewhere). `hypr-layout-toggle` is Omarchy's dwindle/scrolling toggle with
  monocle instead; the choice per workspace is restored on reload.
- Moved to make room: toggle split → **Super+R**,
  keybindings cheat sheet → **Super+Alt+K** (was Omarchy's tmux cheat sheet),
  full width (maximize) → **Super+M** (was Super+Alt+F). Pseudo window (Super+P) is dropped.

### superfile
[superfile](https://superfile.dev) file manager (`spf`). Theme from an Omarchy theme template
(rendered on every theme change, like vicinae), transparent background, code previews through
bat, image previews via the kitty protocol (Ghostty, herdr), nvim as editor, zoxide on `z`.
Default hjkl hotkeys: `q` quits, **`Q` quits and cds the shell** to the last directory (the `spf`
zsh wrapper in `aliases/superfile.zsh`). `n` opens a second file panel; Tab/`H`/`L` switch
between file panels; `s`/`p`/`m` focus sidebar / process bar / metadata. Only `config.toml` is
tracked; superfile writes `hotkeys.toml` and its themes next to it (`NOFOLD`).

### yazi
[yazi](https://yazi-rs.github.io) file manager, started with **`y`**: `q` quits and cds the shell
to yazi's directory, `Q` just quits (`aliases/yazi.zsh`). Hidden files shown, sizes in the list,
directories first; `g q` goes to the dots repo. No theme file, so yazi's default theme uses the
terminal's colors and follows Omarchy. Installs the preview helpers (ffmpeg, 7zip, poppler, resvg,
imagemagick). Only `yazi.toml` and `keymap.toml` are tracked (`NOFOLD`, for `ya pkg`).

### bat
One line of config, `--theme=ansi`: bat uses the terminal's palette, so it follows the theme on
every OS (Omarchy also sets `BAT_THEME=ansi`). delta, fzf/superfile previews and man pages use it.

### gh-dash
[gh-dash](https://github.com/dlvhdr/gh-dash) GitHub dashboard (`gh dash`, a gh extension; also
lazygit's `Ctrl+g` → `l`). Sections: needs my review, my PRs, open PRs, and my / assigned /
involved issues. **Enter** reviews a PR in tuicr, **Shift+Enter** in a new herdr tab, `d` shows the
diff in diffnav. Colors are ANSI numbers, so it follows the terminal theme.

### tuicr
[tuicr](https://github.com/agavra/tuicr) code review TUI (local changes or `tuicr pr owner/repo#n`):
side-by-side, vim keys, `;` leader, typed comments (issue / suggestion / question / nit / praise).
Theme from an Omarchy theme template, linked as `~/.config/tuicr/themes/omarchy.toml`.

### vivaldi
Vivaldi as the default browser (links and Omarchy's web apps open in it), with proprietary codecs.
`~/.config/vivaldi-stable.conf` holds launch flags (native Wayland, gnome-libsecret passwords),
the same as Omarchy's `chromium-flags.conf`. Vivaldi's own settings aren't tracked; sign in to
Vivaldi Sync instead. Omarchy's theme colors only apply to Chromium/Chrome/Brave/Edge.

### surfingkeys
Config for the [Surfingkeys](https://github.com/brookhong/Surfingkeys) extension, linked to
`~/.config/surfingkeys/config.js`. The extension loads it straight from there, once per browser:
enable **Allow access to file URLs** for Surfingkeys on the extensions page, then in Surfingkeys'
settings (Advanced mode) set **Load settings from** to `file:///home/<you>/.config/surfingkeys/config.js`
and Save. After editing the file, Save on that page again to reload it.

### aerospace (macOS)
[AeroSpace](https://nikitabobko.github.io/AeroSpace/guide) tiling window manager with the same
bindings as the hypr bundle and Omarchy, **Left Alt instead of Super**: `alt-h/j/k/l` focus,
`alt-shift-h/j/k/l` move, `alt-1..9` workspaces, `alt-y` tiles ↔ accordion (≈ monocle), `alt-n/p`
next/previous window, `alt-m` fill, `alt-f` native fullscreen, `alt-t` float, `alt-w` close,
`alt-arrows` resize, `alt-enter` terminal, `alt-shift-<letter>` apps (Omarchy's letters). The full
table is at the top of `aerospace.toml`. JankyBorders draws the focus border.

### sketchybar (macOS)
Status bar (SbarLua) with AeroSpace workspaces, calendar, battery, wifi, volume, docker and
GitHub/Linear/Ferdium/brew notification widgets. Installs SbarLua and the fonts, hides the macOS
menu bar. Widget API keys come from `.env` in the repo (gitignored), e.g. `LINEAR_API_KEY=…`.

### macos
macOS preferences via `defaults write` (`bundles/macos/defaults.sh`): fast key repeat, no natural
scrolling, tap to click, Finder list view with hidden files and extensions, an auto-hiding tiny
Dock, PNG screenshots without shadows. Re-runnable; the Dock's app icons are only cleared on the
first install.

### keyboard
The same layer on both OSes:
- **Hold Space → nav layer:** `h j k l` = arrows, `d`/`u` = PageDown/PageUp.
  Tapping types a space. A space typed mid-word is always a space.

**Linux (keyd)** remaps at the input-device level (works everywhere, including TTYs):
- **Caps Lock → Escape**
- Omarchy's **Compose** key moves from Caps Lock to **Right Alt**.
- Edit `bundles/keyboard/system.arch/etc/keyd/default.conf`, then `sudo keyd reload`.
  Panic: **Backspace + Escape + Enter** kills keyd.

**macOS (Karabiner-Elements)** from a [karabiner.ts](https://github.com/evan-liu/karabiner.ts)
project in `bundles/keyboard/karabiner/`:
- **Caps Lock → Hyper** (Escape when tapped), for Leader Key.
- `dots install keyboard` runs `npm ci && npm run build`, which writes the rules into
  `~/.config/karabiner/karabiner.json` (Karabiner's own file, not tracked). Open Karabiner once
  first so it creates that file and gets its permissions. After editing `src/*.ts`, run
  `npm run build` in that folder (or `npm run watch`).
