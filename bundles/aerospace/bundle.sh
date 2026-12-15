# aerospace: tiling window manager for macOS, on Alt (service mode alt-shift-s, resize mode alt-r).
# JankyBorders draws the focused-window border, AutoRaise focuses the window under the mouse,
# sketchybar (its own bundle) shows workspaces and the current mode.
# bin/win moves/resizes tiled and floating windows alike; bin/ws creates/closes workspaces.
# open-default-browser (~/.local/bin) focuses whatever browser macOS has as default.

DESCRIPTION="AeroSpace tiling WM on Alt, window borders, focus follows mouse (AutoRaise)"
OS=(macos)
PACKAGES_BREW=(FelixKratz/formulae/borders dimentium/autoraise/autoraise)
PACKAGES_CASK=(nikitabobko/tap/aerospace)
CONFLICTS=(yabai)

on_install() {
  if pgrep -x AeroSpace >/dev/null; then
    aerospace reload-config && ok "AeroSpace config reloaded"
  else
    open -a AeroSpace
    info "AeroSpace started; grant it Accessibility access when macOS asks"
  fi
}
