-- Omarchy: transparent backgrounds so the terminal (and theme) show through.
-- Uses the omarchy-nvim package's version; the theme hot-reload re-sources this file.
local f = "/usr/share/omarchy-nvim/config/plugin/after/transparency.lua"
if vim.uv.fs_stat(f) then
  dofile(f)
end
