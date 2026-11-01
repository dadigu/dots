# ghostty: terminal config and CaskaydiaCove font.
#
# Linux/Omarchy: ~/.config/ghostty/config stays Omarchy's (theme, font, size, Linux fixes);
# our settings are in dots.conf, included from it. macOS: the whole config is ours.

DESCRIPTION="Ghostty as default terminal, CaskaydiaCove font"
OS=(arch macos)
PACKAGES_ARCH=(ttf-cascadia-code-nerd)   # ghostty itself via `omarchy install terminal`
PACKAGES_CASK=(ghostty font-caskaydia-cove-nerd-font)
NOFOLD=(.config/ghostty)         # Omarchy owns ~/.config/ghostty/config; only dots.conf is ours

FONT="CaskaydiaCove Nerd Font Mono"
INCLUDE_LINE='config-file = ?dots.conf'
INCLUDE_MARK='# >>> dots: ghostty'

on_install() {
  [[ "$DOT_OS" == arch ]] || return 0
  local conf="$HOME/.config/ghostty/config"

  # Install Ghostty and make it the default terminal (Super+Return etc.)
  if is_omarchy; then
    omarchy install terminal ghostty
  else
    sudo pacman -S --needed --noconfirm ghostty
  fi

  # Include our settings from Omarchy's config (last, so they win)
  # Omarchy ships this file; on plain Arch start an empty one
  [[ -f "$conf" ]] || { mkdir -p "$(dirname "$conf")"; : >"$conf"; }
  if ! grep -qF "$INCLUDE_MARK" "$conf"; then
    printf '\n%s\n%s\n' "$INCLUDE_MARK" "$INCLUDE_LINE" >> "$conf"
    ok "included dots.conf from ~/.config/ghostty/config"
  fi

  # Font, the Omarchy way: changes terminals, bar and menus together.
  # Only when still on Omarchy's default, so a later choice isn't overridden.
  if is_omarchy && [[ "$(omarchy font current)" == "JetBrainsMono Nerd Font" ]]; then
    fc-cache -f >/dev/null
    omarchy font set "$FONT"
    ok "system monospace font: $FONT"
  fi

  command -v ghostty >/dev/null && ghostty +validate-config && ok "ghostty config valid"
}

on_remove() {
  [[ "$DOT_OS" == arch ]] || return 0
  local conf="$HOME/.config/ghostty/config"
  [[ -f "$conf" ]] && sed -i "/^$INCLUDE_MARK\$/,+1d" "$conf"
  info "Ghostty stays installed and default; switch back with: omarchy default terminal foot"
}
