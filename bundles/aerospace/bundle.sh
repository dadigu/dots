# aerospace: tiling window manager for macOS, on Alt (service mode alt-shift-s, resize mode alt-shift-r); bindings follow Omarchy with Super as Alt.
# JankyBorders draws the focused-window border, AutoRaise focuses the window under the mouse,
# sketchybar (its own bundle) shows workspaces and the current mode.
# bin/win moves/resizes tiled and floating windows alike; bin/ws switches workspaces on the monitor under the mouse.
# open-default-browser (~/.local/bin) focuses whatever browser macOS has as default.
# Installing also sets the macOS settings AeroSpace recommends (Mission Control grouped by app, no
# macOS drag tiling) but keeps a separate Space per display, so each display has its own menu bar
# and native fullscreen leaves the other displays alone; removing puts back the defaults and quits it.
# AeroSpace recommends one Space across displays instead (spans-displays true): separate Spaces can
# make windows move between displays oddly. If that shows up, this setting is the first suspect.

DESCRIPTION="AeroSpace tiling WM on Alt, window borders, focus follows mouse (AutoRaise)"
OS=(macos)
PACKAGES_BREW=(FelixKratz/formulae/borders dimentium/autoraise/autoraise)
PACKAGES_CASK=(nikitabobko/tap/aerospace)
CONFLICTS=(yabai)

# macOS settings AeroSpace recommends; on_remove puts back Apple's defaults
macos_settings() { # $1 = true (AeroSpace) / false (macOS default)
  local on="$1" off; [[ "$on" == true ]] && off=false || off=true
  defaults write com.apple.spaces spans-displays -bool false            # each display has its own Space
  defaults write com.apple.dock expose-group-apps -bool "$on"           # Mission Control groups windows by app
  defaults write com.apple.WindowManager EnableTilingByEdgeDrag -bool "$off"     # no macOS tiling when dragging to an edge
  defaults write com.apple.WindowManager EnableTopTilingByEdgeDrag -bool "$off"  # ...or to the top
  killall Dock 2>/dev/null || true
}

on_install() {
  macos_settings true
  ok "macOS Spaces and Mission Control set up for AeroSpace (log out once if displays changed)"
  if pgrep -x AeroSpace >/dev/null; then
    aerospace reload-config && ok "AeroSpace config reloaded"
  else
    open -a AeroSpace
    info "AeroSpace started; grant it Accessibility access when macOS asks"
  fi
}

on_remove() {
  macos_settings false
  osascript -e 'quit app "AeroSpace"' 2>/dev/null || true
}
