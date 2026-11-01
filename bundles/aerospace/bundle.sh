# aerospace: tiling window manager for macOS. Bindings mirror the hypr bundle and Omarchy's
# defaults with Left Alt in place of Super (see the table in aerospace.toml).
# JankyBorders draws the focused-window border; sketchybar (its own bundle) shows workspaces.

DESCRIPTION="AeroSpace tiling WM, Hyprland-style bindings on Alt, window borders"
OS=(macos)
PACKAGES_BREW=(FelixKratz/formulae/borders)
PACKAGES_CASK=(nikitabobko/tap/aerospace)

on_install() {
  if pgrep -x AeroSpace >/dev/null; then
    aerospace reload-config && ok "AeroSpace config reloaded"
  else
    open -a AeroSpace
    info "AeroSpace started; grant it Accessibility access when macOS asks"
  fi
}
