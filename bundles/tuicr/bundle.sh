# tuicr: code review TUI (local diffs and GitHub PRs, vim keys). Theme rendered from the
# Omarchy theme (Omarchy theme template), linked as ~/.config/tuicr/themes/omarchy.toml.

DESCRIPTION="tuicr code review TUI, theme follows Omarchy"
OS=(arch)                        # macOS: needs a theme fallback (no Omarchy template there)
PACKAGES_ARCH=(tuicr)
PACKAGES_BREW=(tuicr)
NOFOLD=(.config/tuicr)           # themes/omarchy.toml is a local link, not tracked

TUICR_OMARCHY_THEME="$HOME/.local/state/omarchy/current/theme/tuicr.toml"

on_install() {
  if is_omarchy; then
    if [[ ! -f "$TUICR_OMARCHY_THEME" ]]; then
      step "Rendering the Omarchy theme for tuicr (omarchy theme refresh)"
      omarchy-theme-refresh >/dev/null
    fi
    mkdir -p "$HOME/.config/tuicr/themes"
    ln -sfn "$TUICR_OMARCHY_THEME" "$HOME/.config/tuicr/themes/omarchy.toml"
    ok "tuicr follows the Omarchy theme"
  fi
}

on_remove() {
  rm -f "$HOME/.config/tuicr/themes/omarchy.toml"
}
