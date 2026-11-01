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

-- Vim keys for focus and move/swap
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))

-- Floating windows move 50px, tiled ones swap (hypr-move)
o.bind("SUPER + SHIFT + H", "Move/swap window left", "hypr-move l", { repeating = true })
o.bind("SUPER + SHIFT + J", "Move/swap window down", "hypr-move d", { repeating = true })
o.bind("SUPER + SHIFT + K", "Move/swap window up", "hypr-move u", { repeating = true })
o.bind("SUPER + SHIFT + L", "Move/swap window right", "hypr-move r", { repeating = true })

-- Arrows resize, tiled or floating (were focus, now on hjkl). Super+Shift+arrows still swap.
for _, key in ipairs({ "LEFT", "RIGHT", "UP", "DOWN" }) do hl.unbind("SUPER + " .. key) end
o.bind("SUPER + LEFT", "Shrink window width", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })
o.bind("SUPER + RIGHT", "Grow window width", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })
o.bind("SUPER + UP", "Shrink window height", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })
o.bind("SUPER + DOWN", "Grow window height", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

-- Cycle windows on the workspace; in monocle this brings the next window to the front
o.bind("SUPER + N", "Focus on next window", "hypr-cycle next")
o.bind("SUPER + P", "Focus on previous window", "hypr-cycle prev")
