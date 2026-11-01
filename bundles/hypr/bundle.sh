# hypr: personal Hyprland tweaks on top of Omarchy's defaults (one drop-in, dot.d/hypr.lua).

DESCRIPTION="Hyprland tweaks: Super+hjkl focus, Super+Shift+hjkl swap"
OS=(arch)

on_install() { hypr_reload; }
