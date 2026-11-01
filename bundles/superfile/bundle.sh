# superfile: terminal file manager (`spf`). Theme "dots": on Omarchy it links to the rendered
# Omarchy theme template; on macOS it's Catppuccin Macchiato (rendered from the same template
# with tools/render-theme). Previews use bat (theme-aware), editor is $EDITOR (nvim).
# macOS: superfile honors XDG_CONFIG_HOME/XDG_STATE_HOME (set in .zshenv), so ~/.config works.
# q quits, Q quits and cds the shell to the last directory (zsh wrapper in aliases/superfile.zsh).

DESCRIPTION="superfile file manager (spf): Omarchy theme, bat previews, Q = quit + cd"
OS=(arch macos)
PACKAGES_ARCH=(superfile)
PACKAGES_BREW=(superfile)
DEPENDS=(zsh)                    # bat, zoxide and the spf wrapper come with zsh
NOFOLD=(.config/superfile .config/superfile/theme)   # superfile writes hotkeys.toml and its themes there

SPF_OMARCHY_THEME="$HOME/.local/state/omarchy/current/theme/superfile.toml"

on_install() {
  if is_omarchy; then
    if [[ ! -f "$SPF_OMARCHY_THEME" ]]; then
      step "Rendering the Omarchy theme for superfile (omarchy theme refresh)"
      omarchy-theme-refresh >/dev/null
    fi
    mkdir -p "$HOME/.config/superfile/theme"
    rm -f "$HOME/.config/superfile/theme/omarchy.toml"   # old name
    ln -sfn "$SPF_OMARCHY_THEME" "$HOME/.config/superfile/theme/dots.toml"
    ok "superfile follows the Omarchy theme"
  fi
}

on_remove() {
  [[ "$DOT_OS" == arch ]] && rm -f "$HOME/.config/superfile/theme/dots.toml"
  return 0
}
