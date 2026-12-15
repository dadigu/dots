# hypr: personal Hyprland tweaks on top of Omarchy's defaults, in one drop-in (dot.d/hypr.lua).
#   Super+H/J/K/L focus · Super+Shift+H/J/K/L move a floating window 50px or swap a tiled one
#   Super+arrows resize, tiled or floating (hold to repeat) · Super+Shift+arrows swap
#   Super+Y dwindle ↔ monocle (one full-size window at a time); Super+N/P cycle windows.
#     The choice per workspace survives a reload.
#   Moved to make room: toggle split → Super+R, keybindings cheat sheet → Super+Alt+K,
#   maximize → Super+M. Pseudo window (Super+P) is dropped.

DESCRIPTION="Hyprland tweaks: vim-key focus/move, arrow resize, monocle toggle"
OS=(arch)

on_install() { hypr_reload; }
