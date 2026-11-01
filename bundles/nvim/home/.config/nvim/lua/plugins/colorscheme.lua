-- Colorscheme when there's no Omarchy theme (e.g. macOS).
-- On Omarchy, lua/plugins/theme.lua (linked to the current Omarchy theme) sets it instead.

if vim.uv.fs_stat(vim.fn.stdpath("config") .. "/lua/plugins/theme.lua") then
  return {}
end

return {
  {
    "LazyVim/LazyVim",
    opts = { colorscheme = "catppuccin-macchiato" },
  },
  {
    "catppuccin",
    opts = { transparent_background = true },
  },
}
