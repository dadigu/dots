# yabai: the previous tiling window manager, kept as a fallback for AeroSpace. skhd holds its
# hotkeys (Alt, like AeroSpace), JankyBorders the window border. sketchybar reads yabai's spaces
# through its wm/ folder when yabai is the one running.
# Switch: `dots remove aerospace && dots install yabai`, then start both services.
# `sudo yabai --load-sa` needs a sudoers entry for the scripting addition; it has to be
# regenerated after every yabai upgrade (see yabai's wiki, "Configure scripting addition").

DESCRIPTION="yabai tiling WM + skhd hotkeys (fallback for AeroSpace)"
OS=(macos)
CONFLICTS=(aerospace)
PACKAGES_BREW=(koekeishiya/formulae/yabai koekeishiya/formulae/skhd FelixKratz/formulae/borders jq)

on_install() {
  info "start it with: yabai --start-service && skhd --start-service"
  info "scripting addition: add the sudoers entry from yabai's wiki (again after each upgrade)"
}
