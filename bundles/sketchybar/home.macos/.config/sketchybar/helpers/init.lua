-- Add the sketchybar Lua module to the package cpath
package.cpath = package.cpath .. ";" .. os.getenv("HOME") .. "/.local/share/sketchybar_lua/?.so"

-- Also check the helpers directory for the compiled module.
-- Derive the path from HOME directly rather than the ambiguous CONFIG_DIR
-- env var, which collides with other tools (e.g. lazygit) that also read it.
local config_dir = os.getenv("HOME") .. "/.config/sketchybar"
package.cpath = package.cpath .. ";" .. config_dir .. "/helpers/?.so"

-- Source .env for API keys (LINEAR_API_KEY, ...) from the dots repo (gitignored). The repo is
-- wherever ~/.local/bin/dots links to (sketchybar runs without the shell's DOTFILES_PATH).
local function dots_root()
  local p = io.popen('readlink "$HOME/.local/bin/dots" 2>/dev/null')
  local target = p and p:read("*l") or ""
  if p then p:close() end
  return (target:match("^(.*)/dots$")) or (os.getenv("HOME") .. "/dots")
end
local env_file = dots_root() .. "/.env"
local f = io.open(env_file, "r")
if f then
  for line in f:lines() do
    local key, value = line:match("^([%w_]+)=(.+)$")
    if key and value and not line:match("^#") then
      -- Set as environment variable for sbar.exec child processes
      os.execute("export " .. key .. "=" .. value)
      -- Store in a global table for Lua access
      ENV = ENV or {}
      ENV[key] = value
    end
  end
  f:close()
end
