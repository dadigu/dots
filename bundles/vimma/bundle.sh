# vimma: keyboard-driven browser. Only config.toml is ours; vimma keeps its own state next to
# it. Valid keys: https://vimma.dev/docs/config/ (`:config` opens the file, saves reload it).
# Two copies of config.toml, identical except [theme]: on Omarchy vimma follows the Omarchy theme
# by itself; on macOS [theme.colors] sets Catppuccin Macchiato. Edit both (tests/run checks).

DESCRIPTION="Vimma browser config (follows the Omarchy theme; Catppuccin on macOS)"
OS=(arch macos)
PACKAGES_AUR=(vimma-bin)
PACKAGES_CASK=(vimma-browser/tap/vimma)
NOFOLD=(.config/vimma)
