-- vicinae bundle (~/dotfiles/bundles/vicinae)
-- Super+Space: Vicinae launcher. Super+Alt+Space: Omarchy menu (was Super+Space;
-- Omarchy's Super+Alt+Space apps menu is covered by Vicinae).
hl.unbind("SUPER + SPACE")
hl.unbind("SUPER + ALT + SPACE")
o.bind("SUPER + SPACE", "Launcher (Vicinae)", "vicinae toggle")
o.bind("SUPER + ALT + SPACE", "Omarchy menu", "omarchy-menu toggle")

-- From docs.vicinae.com/quickstart/hyprland-lua
hl.layer_rule({ match = { namespace = "vicinae" }, name = "vicinae-blur", blur = true, ignore_alpha = 0 })
hl.layer_rule({ match = { namespace = "vicinae" }, name = "vicinae-no-animation", no_anim = true })

-- Alt + the key below Escape: clipboard history (physical key, so it survives layout changes)
o.bind("ALT + code:49", "Clipboard history (Vicinae)", "vicinae vicinae://launch/clipboard/history")
