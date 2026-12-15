# tuicr: code review TUI for local changes or `tuicr pr owner/repo#n`: side-by-side, vim keys,
# `;` leader, typed comments (issue / suggestion / question / nit / praise), w toggles wrap.
# Theme "dots": on Omarchy it links to the rendered Omarchy theme template; on macOS it's
# Catppuccin Macchiato (rendered from the same template with tools/render-theme).

DESCRIPTION="tuicr code review TUI, theme follows Omarchy"
OS=(arch macos)
PACKAGES_ARCH=(tuicr)
PACKAGES_BREW=(tuicr)
NOFOLD=(.config/tuicr .config/tuicr/themes)   # the Omarchy theme link is local, not tracked

TUICR_OMARCHY_THEME="$HOME/.local/state/omarchy/current/theme/tuicr.toml"

on_install() {
  if is_omarchy; then
    if [[ ! -f "$TUICR_OMARCHY_THEME" ]]; then
      step "Rendering the Omarchy theme for tuicr (omarchy theme refresh)"
      omarchy-theme-refresh >/dev/null
    fi
    mkdir -p "$HOME/.config/tuicr/themes"
    rm -f "$HOME/.config/tuicr/themes/omarchy.toml"   # old name
    ln -sfn "$TUICR_OMARCHY_THEME" "$HOME/.config/tuicr/themes/dots.toml"
    ok "tuicr follows the Omarchy theme"
  fi
}

on_remove() {
  [[ "$DOT_OS" == arch ]] && rm -f "$HOME/.config/tuicr/themes/dots.toml"
  return 0
}
