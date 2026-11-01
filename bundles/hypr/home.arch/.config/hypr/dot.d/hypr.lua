-- hypr bundle (~/dotfiles/bundles/hypr): tweaks on top of Omarchy's bindings.
-- See all bindings: Super+Alt+K (moved from Super+K).

-- Free up Super+J/K/L, Super+Alt+K (Omarchy's tmux cheat sheet, unused here), Super+Alt+F and Super+P (pseudo window)
hl.unbind("SUPER + J")
hl.unbind("SUPER + K")
hl.unbind("SUPER + L")
hl.unbind("SUPER + ALT + K")
hl.unbind("SUPER + ALT + F")
hl.unbind("SUPER + P")

-- Their new homes
o.bind("SUPER + R", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("SUPER + Y", "Toggle workspace layout (dwindle/monocle)", "hypr-layout-toggle")
o.bind("SUPER + ALT + K", "Keybindings", "omarchy-menu-keybindings")
o.bind("SUPER + M", "Full width", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Vim keys for focus and swap (Omarchy's Super+arrows / Super+Shift+arrows still work)
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))

o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))

-- Cycle windows on the workspace; in monocle this brings the next window to the front
o.bind("SUPER + N", "Focus on next window", hl.dsp.window.cycle_next())
o.bind("SUPER + P", "Focus on previous window", hl.dsp.window.cycle_next({ next = false }))
