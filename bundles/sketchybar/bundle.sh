# sketchybar: macOS status bar (SbarLua config) with AeroSpace workspaces, calendar, battery,
# wifi, volume, docker and GitHub/Linear/Ferdium/brew notification widgets.
# API keys for the widgets come from .env in the repo (gitignored), e.g. LINEAR_API_KEY=...

DESCRIPTION="sketchybar status bar with AeroSpace workspaces and notification widgets"
OS=(macos)
DEPENDS=(aerospace git)          # workspaces come from AeroSpace; the GitHub widget uses gh
PACKAGES_BREW=(FelixKratz/formulae/sketchybar lua ajrosen/tap/icalPal)
PACKAGES_CASK=(font-sketchybar-app-font font-sf-pro font-sf-mono sf-symbols)

on_install() {
  # SbarLua: the Lua module the config is written in (builds into ~/.local/share/sketchybar_lua)
  if [[ ! -f "$HOME/.local/share/sketchybar_lua/sketchybar.so" ]]; then
    step "Building SbarLua"
    local tmp; tmp="$(mktemp -d)"
    git clone --depth 1 https://github.com/FelixKratz/SbarLua.git "$tmp/SbarLua"
    (cd "$tmp/SbarLua" && make install)
    rm -rf "$tmp"
  fi

  # sketchybar replaces the macOS menu bar
  defaults write NSGlobalDomain _HIHideMenuBar -bool true
  killall SystemUIServer 2>/dev/null || true

  brew services restart sketchybar
  ok "sketchybar running (reload: sketchybar --reload)"
}

on_remove() {
  brew services stop sketchybar 2>/dev/null || true
  defaults write NSGlobalDomain _HIHideMenuBar -bool false
  killall SystemUIServer 2>/dev/null || true
}
