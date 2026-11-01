-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- Set the clipboard option to use the system clipboard

vim.g.lazyvim_eslint_auto_format = true

-- Use the Snacks picker (modern LazyVim default). Without this, our install
-- (install_version 7) is grandfathered onto fzf-lua.
vim.g.lazyvim_picker = "snacks"

-- Unsync registries with OS clipboard
vim.opt.clipboard = ""

-- Omarchy: clipboard provider that also works inside herdr, tmux and SSH
-- (from the omarchy-nvim package, so it follows Omarchy updates)
local remote_clipboard = "/usr/share/omarchy-nvim/config/lua/config/remote_clipboard.lua"
if vim.uv.fs_stat(remote_clipboard) then
  dofile(remote_clipboard).setup()
end
