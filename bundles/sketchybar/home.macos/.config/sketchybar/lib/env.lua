-- Secrets live in .env at the root of the dots repo (gitignored, never committed). The repo is
-- wherever ~/.local/bin/dots links to (sketchybar runs without the shell's DOTFILES_PATH).
--
-- Values are never put into Lua strings that end up in commands: `M.shell`
-- returns a snippet that makes the shell read the value itself, so the secret
-- doesn't appear in sketchybar's item properties or in other processes' argv.
local M = {}

local function dots_root()
  local p = io.popen('readlink "$HOME/.local/bin/dots" 2>/dev/null')
  local target = p and p:read("*l") or ""
  if p then
    p:close()
  end
  return target:match("^(.*)/dots$") or (os.getenv("HOME") .. "/dots")
end

M.path = dots_root() .. "/.env"

function M.has(key)
  local f = io.open(M.path, "r")
  if not f then
    return false
  end
  for line in f:lines() do
    local k, v = line:match("^([%w_]+)=(.+)$")
    if k == key and v ~= "" then
      f:close()
      return true
    end
  end
  f:close()
  return false
end

-- Shell expression that expands to the value of `key`.
function M.shell(key)
  return string.format([["$(sed -n 's/^%s=//p' '%s' | head -n1)"]], key, M.path)
end

return M
