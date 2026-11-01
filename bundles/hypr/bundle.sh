# hypr: personal Hyprland tweaks on top of Omarchy's defaults (one drop-in, dot.d/hypr.lua).

DESCRIPTION="Hyprland tweaks: vim-key focus/move, arrow resize, monocle toggle"
OS=(arch)

on_install() { hypr_reload; }
