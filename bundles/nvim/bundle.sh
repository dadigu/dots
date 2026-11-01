# nvim: LazyVim config. On Omarchy it follows the system theme and reuses the
# integration pieces shipped in the omarchy-nvim package (see lua/plugins/omarchy.lua).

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
