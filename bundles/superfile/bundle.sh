# superfile: terminal file manager (`spf`). Theme follows Omarchy (rendered from an Omarchy
# theme template), previews use bat (theme-aware), editor is $EDITOR (nvim).
# q quits, Q quits and cds the shell to the last directory (zsh wrapper in aliases/superfile.zsh).

DESCRIPTION="superfile file manager (spf): Omarchy theme, bat previews, Q = quit + cd"
OS=(arch)                        # macOS: config dir needs checking first
PACKAGES_ARCH=(superfile)
PACKAGES_BREW=(superfile)
DEPENDS=(zsh)                    # bat, zoxide and the spf wrapper come with zsh
NOFOLD=(.config/superfile)       # superfile writes hotkeys.toml, theme/ there

SPF_OMARCHY_THEME="$HOME/.local/state/omarchy/current/theme/superfile.toml"

on_install() {
  if is_omarchy; then
    if [[ ! -f "$SPF_OMARCHY_THEME" ]]; then
      step "Rendering the Omarchy theme for superfile (omarchy theme refresh)"
      omarchy-theme-refresh >/dev/null
    fi
    mkdir -p "$HOME/.config/superfile/theme"
    ln -sfn "$SPF_OMARCHY_THEME" "$HOME/.config/superfile/theme/omarchy.toml"
    ok "superfile follows the Omarchy theme"
  fi
}

on_remove() {
  rm -f "$HOME/.config/superfile/theme/omarchy.toml"
}
