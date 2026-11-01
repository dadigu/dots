-- Managed by ~/dotfiles (bundles/keyboard).
-- keyd turns Caps Lock into Escape, so Omarchy's Compose key (default:
-- compose:caps) moves to Right Alt. Compose + ' + a = á, Compose + d + - = ð, etc.
-- Caps Lock itself stays on both Shifts (Omarchy default).
hl.config({
  input = {
    kb_options = "compose:ralt,shift:both_capslock_cancel",
  },
})
