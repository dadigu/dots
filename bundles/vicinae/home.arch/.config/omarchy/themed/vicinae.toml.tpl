# Vicinae theme rendered by Omarchy from the current theme's colors.toml on every
# `omarchy theme set` (template from ~/dotfiles, bundles/vicinae). Styled after the
# Omarchy menu: opaque background, accent border, subtly tinted selected row.
# Linked as ~/.local/share/vicinae/themes/omarchy.toml.

[meta]
version = 1
name = "Omarchy"
description = "Follows the current Omarchy theme"
variant = "{{ mode }}"
inherits = "vicinae-{{ mode }}"

[colors.core]
accent = "{{ accent }}"
accent_foreground = "{{ background }}"
background = "{{ background }}"
foreground = "{{ foreground }}"
secondary_background = "{{ dark_background }}"
border = "{{ mix background foreground 14% }}"

[colors.main_window]
border = "{{ accent }}"

[colors.settings_window]
border = "{{ accent }}"

[colors.accents]
blue = "{{ blue }}"
green = "{{ green }}"
magenta = "{{ magenta }}"
orange = "{{ orange }}"
red = "{{ red }}"
yellow = "{{ yellow }}"
cyan = "{{ cyan }}"
purple = "{{ purple }}"

[colors.text]
muted = "{{ dark_foreground }}"
placeholder = "{{ muted }}"
danger = "{{ red }}"
success = "{{ green }}"
selection = { background = "{{ selection_background }}", foreground = "{{ selection_foreground }}" }

[colors.input]
border_focus = "{{ accent }}"
border_error = "{{ red }}"

[colors.list.item.selection]
background = "{{ mix background foreground 8% }}"
foreground = "{{ foreground }}"
secondary_background = "{{ mix background foreground 12% }}"
secondary_foreground = "{{ foreground }}"

[colors.grid.item]
background = "{{ mix background foreground 6% }}"

[colors.loading]
bar = "{{ accent }}"
