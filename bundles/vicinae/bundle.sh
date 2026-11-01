# vicinae: Raycast-like launcher on Super+Space; the Omarchy menu moves to Super+Alt+Space,
# clipboard history on Alt+` (key below Escape).
# Runs as the systemd user service shipped with the package (Omarchy's session uses uwsm,
# which exports the session environment to systemd, so launched apps get the right env).
#
# Looks like part of Omarchy:
#   - theme: ~/.config/omarchy/themed/vicinae.toml.tpl is rendered by Omarchy on every theme
#     change; ~/.local/share/vicinae/themes/omarchy.toml links to the result, and a
#     theme-set hook restarts Vicinae to load it.
#   - font: "monospace" follows `omarchy font set` (fontconfig); a font-set hook restarts it.
#   - square corners and a 2px border, like the Omarchy menu (dots.json).
# settings.json is Vicinae's own (the settings GUI rewrites it); we only add our import and
# the theme name to it.

DESCRIPTION="Vicinae launcher (Super+Space), clipboard (Alt+\`), Omarchy theme + font"
OS=(arch)
PACKAGES_AUR=(vicinae-bin)
NOFOLD=(.config/vicinae)         # settings.json is Vicinae's own (its GUI rewrites it)

VICINAE_SETTINGS="$HOME/.config/vicinae/settings.json"
OMARCHY_VICINAE_THEME="$HOME/.local/state/omarchy/current/theme/vicinae.toml"

# settings.json is JSONC; the GUI drops comments on every save anyway, so strip the
# full-line ones before editing it with jq.
vicinae_settings_edit() { # $1 = jq filter
  local tmp; tmp="$(mktemp)"
  if [[ -f "$VICINAE_SETTINGS" ]]; then
    sed -E '/^[[:space:]]*\/\//d' "$VICINAE_SETTINGS" | jq "$1" >"$tmp"
  else
    jq -n "$1" >"$tmp"
  fi
  mv "$tmp" "$VICINAE_SETTINGS"
}

on_install() {
  # Render the Omarchy-themed template once (later theme changes render it automatically)
  if [[ ! -f "$OMARCHY_VICINAE_THEME" ]] && is_omarchy; then
    step "Rendering the Omarchy theme for Vicinae (omarchy theme refresh)"
    omarchy-theme-refresh >/dev/null
  fi
  mkdir -p "$HOME/.local/share/vicinae/themes"
  ln -sfn "$OMARCHY_VICINAE_THEME" "$HOME/.local/share/vicinae/themes/omarchy.toml"

  mkdir -p "$(dirname "$VICINAE_SETTINGS")"
  vicinae_settings_edit '
    .imports = ((.imports // []) - ["./dots.json"] + ["./dots.json"])
    | .theme.dark.name = "omarchy" | .theme.light.name = "omarchy"'
  ok "Vicinae uses the Omarchy theme and font"

  systemctl --user daemon-reload
  systemctl --user enable vicinae.service
  systemctl --user restart vicinae.service
  systemctl --user is-active --quiet vicinae.service || die "vicinae.service failed to start (journalctl --user -u vicinae)"
  ok "vicinae server running"

  hypr_reload
}

on_remove() {
  systemctl --user disable --now vicinae.service 2>/dev/null || true
  rm -f "$HOME/.local/share/vicinae/themes/omarchy.toml"
  [[ -f "$VICINAE_SETTINGS" ]] && vicinae_settings_edit '
    .imports = ((.imports // []) - ["./dots.json"])
    | del(.theme)'
  info "Omarchy's Super+Space menu is back"
}
