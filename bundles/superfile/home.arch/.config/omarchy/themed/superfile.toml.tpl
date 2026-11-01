# superfile theme rendered by Omarchy from the current theme's colors.toml on every
# `omarchy theme set` (template from ~/dotfiles, bundles/superfile).
# Linked as ~/.config/superfile/theme/omarchy.toml.

# Unused: code previews go through bat (code_previewer = "bat"), which follows the theme.
code_syntax_highlight = "catppuccin-mocha"

full_screen_fg = "{{ foreground }}"
full_screen_bg = "{{ background }}"

gradient_color = ["{{ accent }}", "{{ magenta }}"]
directory_icon_color = "{{ accent }}"

file_panel_fg = "{{ foreground }}"
file_panel_bg = "{{ background }}"
file_panel_border = "{{ muted }}"
file_panel_border_active = "{{ accent }}"
file_panel_top_directory_icon = "{{ green }}"
file_panel_top_path = "{{ accent }}"
file_panel_item_selected_fg = "{{ accent }}"
file_panel_item_selected_bg = "{{ background }}"

footer_fg = "{{ foreground }}"
footer_bg = "{{ background }}"
footer_border = "{{ muted }}"
footer_border_active = "{{ accent }}"

sidebar_fg = "{{ foreground }}"
sidebar_bg = "{{ background }}"
sidebar_title = "{{ cyan }}"
sidebar_border = "{{ background }}"
sidebar_border_active = "{{ accent }}"
sidebar_item_selected_fg = "{{ accent }}"
sidebar_item_selected_bg = "{{ background }}"
sidebar_divider = "{{ muted }}"

modal_fg = "{{ foreground }}"
modal_bg = "{{ background }}"
modal_border_active = "{{ accent }}"
modal_cancel_fg = "{{ background }}"
modal_cancel_bg = "{{ red }}"
modal_confirm_fg = "{{ background }}"
modal_confirm_bg = "{{ accent }}"

help_menu_hotkey = "{{ accent }}"
help_menu_title = "{{ magenta }}"

cursor = "{{ cursor }}"
correct = "{{ green }}"
error = "{{ red }}"
hint = "{{ cyan }}"
cancel = "{{ red }}"
