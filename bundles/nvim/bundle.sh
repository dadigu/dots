# nvim: LazyVim config, shared between Linux and macOS.
#   Omarchy: follows the system theme. lua/plugins/theme.lua links to the current Omarchy theme
#     (gitignored); lua/plugins/omarchy.lua loads Omarchy's theme plugins, live theme reload,
#     clipboard provider and transparency from the omarchy-nvim package.
#   Elsewhere: Catppuccin Macchiato, transparent.
#   ctrl+h/j/k/l moves across nvim splits and herdr panes (herdr-splits.nvim; in the Herdr app,
#   the dx-nav mod).
# Aliases: n (nvim), nf (fzf-pick a file), ng (open every changed file; `ng -O` for vsplits).

DESCRIPTION="Neovim (LazyVim) config; follows the Omarchy theme"
OS=(arch macos)
PACKAGES_ARCH=(neovim ripgrep fd lazygit tree-sitter-cli wl-clipboard)
PACKAGES_BREW=(neovim ripgrep fd lazygit tree-sitter)
REPLACE=(.config/nvim)   # back up Omarchy's stock ~/.config/nvim and link ours whole

on_install() {
  local cfg="$HOME/.config/nvim"
  local omarchy_theme="$HOME/.local/state/omarchy/current/theme/neovim.lua"

  # Follow the Omarchy theme: link lua/plugins/theme.lua to the current theme (gitignored)
  if [[ -f "$omarchy_theme" ]]; then
    ln -sfn "$omarchy_theme" "$cfg/lua/plugins/theme.lua"
    ok "nvim follows the Omarchy theme"
  fi

  step "Installing plugins (headless, may take a minute)"
  nvim --headless "+Lazy! install" "+Lazy! restore" +qa 2>&1 | tail -n 3 || true
  ok "plugins installed at the versions in lazy-lock.json"
}

on_remove() {
  rm -f "$HOME/.config/nvim/lua/plugins/theme.lua"
}
