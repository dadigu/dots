# dots

Dotfiles for macOS and Linux, installed one app at a time.

Every app is an opt-in **bundle**: `dots install nvim` installs its packages, links its config
into place and runs its setup. Nothing else gets touched, so a fresh machine gets exactly the
bundles you pick, and a shared machine can take just one.

- **One command per app.** Packages, config and setup travel together, dependencies included.
- **One repo for both systems.** A bundle carries its macOS and Linux sides side by side.
- **The repo is the live config.** Configs are symlinks: edit a file here and the app sees it.
- **Colors follow your terminal.** Bundles use the terminal's palette (and the Omarchy theme on
  Omarchy) instead of a fixed theme.

Linux is developed and tested on [Omarchy](https://omarchy.org) / Arch. Links and configs work on
any Linux; package installs currently use pacman and the AUR.

## Quick start

**macOS.** `dots` runs on the bash macOS ships, so nothing needs installing first (`git` offers
to install the Command Line Tools the first time).

```bash
git clone https://github.com/dadigu/dots ~/dots
~/dots/dots setup                 # Command Line Tools + Homebrew
~/dots/dots install @mac           # or pick bundles: dots install zsh git nvim
```

**Omarchy / Arch**

```bash
git clone https://github.com/dadigu/dots ~/dots
~/dots/dots setup
~/dots/dots install @omarchy       # or pick bundles: dots install keyboard git zsh
```

`@mac` and `@omarchy` are **profiles**: plain lists of bundles in [profiles/](profiles/). Copy one
to make your own.

Clone it anywhere: the first install links `dots` to `~/.local/bin/dots`, and everything that
needs the repo finds it through that link. After moving the repo, run `<new path>/dots link` once.

## Bundles

Each name links to the bundle's `bundle.sh`, whose opening comment covers its keys and how to
change it.

<!-- bundles:start -->
| Bundle | What it is | OS |
|---|---|---|
| [aerospace](bundles/aerospace/bundle.sh) | AeroSpace tiling WM on Alt, window borders, focus follows mouse (AutoRaise) | macOS |
| [ai](bundles/ai/bundle.sh) | Claude Code, Codex, and cl* aliases | macOS · Linux |
| [apps](bundles/apps/bundle.sh) | Desktop apps: browsers, 1Password, Obsidian, Spotify, Zed, … | macOS · Linux |
| [bat](bundles/bat/bundle.sh) | bat config: ANSI theme, follows the terminal colors | macOS · Linux |
| [cli](bundles/cli/bundle.sh) | btop, tealdeer (tldr), tree | macOS · Linux |
| [dev](bundles/dev/bundle.sh) | lazysql, Beekeeper Studio, Bruno | macOS · Linux |
| [docker](bundles/docker/bundle.sh) | Docker, lazydocker (dk) and dk* container aliases | macOS · Linux |
| [fonts](bundles/fonts/bundle.sh) | Coding fonts: Caskaydia Mono, Fira Code, Hack, Space Mono (Nerd Fonts) | macOS · Linux |
| [gh-dash](bundles/gh-dash/bundle.sh) | gh-dash PR/issue dashboard (gh dash): tuicr reviews, diffnav diffs | macOS · Linux |
| [ghostty](bundles/ghostty/bundle.sh) | Ghostty as default terminal, CaskaydiaCove font | macOS · Linux |
| [git](bundles/git/bundle.sh) | git config, delta pager, per-folder identities (git-identity), GitHub CLI | macOS · Linux |
| [herdr](bundles/herdr/bundle.sh) | herdr config (theme follows terminal) + herdr-splits, sessionizer, reviewr, plugin manager | macOS · Linux |
| [homebrew](bundles/homebrew/bundle.sh) | Homebrew TUIs (bbrew, lazybrew) and br* aliases | macOS |
| [hypr](bundles/hypr/bundle.sh) | Hyprland tweaks: vim-key focus/move, arrow resize, monocle toggle | Linux |
| [keyboard](bundles/keyboard/bundle.sh) | Caps→Esc, hold-Space nav layer (keyd on Linux, Karabiner on macOS) | macOS · Linux |
| [lazygit](bundles/lazygit/bundle.sh) | lazygit config: delta diffs, open in nvim, GitHub PR commands | macOS · Linux |
| [leader-key](bundles/leader-key/bundle.sh) | Leader Key launcher (Hyper, then letters), config in ~/.config/leader-key | macOS |
| [mac-utils](bundles/mac-utils/bundle.sh) | macOS utilities: CleanShot, Homerow, Shortcat, MonitorControl, DisplayLink, … | macOS |
| [macos](bundles/macos/bundle.sh) | macOS preferences: fast key repeat, Finder, Dock, screenshots, trackpad | macOS |
| [nvim](bundles/nvim/bundle.sh) | Neovim (LazyVim) config; follows the Omarchy theme | macOS · Linux |
| [raycast](bundles/raycast/bundle.sh) | Raycast + script commands | macOS |
| [sketchybar](bundles/sketchybar/bundle.sh) | sketchybar status bar with AeroSpace workspaces and notification widgets | macOS |
| [starship](bundles/starship/bundle.sh) | starship prompt: path + git, duration, vi-mode indicator | macOS · Linux |
| [superfile](bundles/superfile/bundle.sh) | superfile file manager (spf): Omarchy theme, bat previews, Q = quit + cd | macOS · Linux |
| [surfingkeys](bundles/surfingkeys/bundle.sh) | Surfingkeys extension config, loaded from ~/.config/surfingkeys/config.js | macOS · Linux |
| [tuicr](bundles/tuicr/bundle.sh) | tuicr code review TUI, theme follows Omarchy | macOS · Linux |
| [vicinae](bundles/vicinae/bundle.sh) | Vicinae launcher (Super+Space), clipboard (Alt+`), Omarchy theme + font | Linux |
| [vimma](bundles/vimma/bundle.sh) | Vimma browser (follows the Omarchy theme; Catppuccin on macOS) | macOS · Linux |
| [vivaldi](bundles/vivaldi/bundle.sh) | Vivaldi browser (native Wayland flags on Linux) | macOS · Linux |
| [yabai](bundles/yabai/bundle.sh) | yabai tiling WM + skhd hotkeys (fallback for AeroSpace) | macOS |
| [yazi](bundles/yazi/bundle.sh) | yazi file manager (y): previews, q = quit + cd, theme follows the terminal | macOS · Linux |
| [zsh](bundles/zsh/bundle.sh) | zsh + plugins (autosuggestions, highlighting, vi-mode), core aliases, login shell | macOS · Linux |
<!-- bundles:end -->

## Commands

| Command | What it does |
|---|---|
| `dots setup` | Prepare a fresh machine (macOS: Command Line Tools, Homebrew) |
| `dots list` | Show bundles (● = installed) |
| `dots install <bundle>…` | Install packages, link config, run setup (dependencies first) |
| `dots install @<profile>` | Install every bundle in `profiles/<profile>` (mix with names: `@mac docker`) |
| `dots link [bundle]…` | Recreate the links only, e.g. after adding a file to a bundle |
| `dots remove <bundle>…` | Undo setup and remove the links (packages stay installed) |
| `dots status` | Check that installed bundles are fully linked |
| `dots cd` | Print the repo's path |

Installing is safe to repeat. Packages that are already there are left as they are: nothing is
upgraded (on Omarchy, packages go through `omarchy pkg add`), and on macOS an app already in
`/Applications` is adopted by Homebrew. Anything a link would replace is moved to
`~/.local/state/dots/backups/<timestamp>/` first.

## How it works

A bundle is a folder in `bundles/` with a `bundle.sh` (what to install, on which OS, setup
hooks) and the config files to link, split by OS: `home/` for every system, `home.macos/` and
`home.arch/` for one. A bundle's shell aliases come with it, so they exist only when the bundle
is installed. [GLOSSARY.md](GLOSSARY.md) defines the terms, and
[docs/adr/](docs/adr/) records the design decisions behind them.

Secrets never go in the repo. The few widgets that need an API key read it from `.env` at the
repo root, which is gitignored.

## Contributing

[docs/writing-a-bundle.md](docs/writing-a-bundle.md) covers the bundle format, hooks and tests.
Agents start at [AGENTS.md](AGENTS.md).

## License

[MIT](LICENSE).
