-- Omarchy integration. Loads the plugin specs Omarchy ships in the omarchy-nvim
-- package directly from it, so they follow Omarchy updates:
--   all-themes               every theme's colorscheme plugin (for live switching)
--   omarchy-theme-hotreload  re-applies the theme when `omarchy theme set` runs
--   lualine-transparent      statusline shows the terminal background
--   disable-news-alert       no LazyVim/Neovim news popups
-- The active theme itself comes from lua/plugins/theme.lua, a symlink to
-- Omarchy's current theme created by `dots install nvim` (not tracked in git).
-- On systems without Omarchy this file returns nothing.

local dir = "/usr/share/omarchy-nvim/config/lua/plugins/"
if not vim.uv.fs_stat(dir) then
  return {}
end

local specs = {}
for _, name in ipairs({ "all-themes", "omarchy-theme-hotreload", "lualine-transparent", "disable-news-alert" }) do
  local ok, spec = pcall(dofile, dir .. name .. ".lua")
  if ok and type(spec) == "table" then
    table.insert(specs, spec)
  end
end
return specs
