-- Turns an AeroSpace mode's bindings into short rows for a which-key popup:
--   { { keys = "h j k l", text = "resize" }, { keys = "esc enter", text = "back" }, ... }
-- Keys that do the same thing in each direction share a row, as do keys with the
-- same description.
local M = {}

local DIRECTIONS = { "left", "down", "up", "right" }
local DIRECTION_OF = { h = "left", j = "down", k = "up", l = "right" }
local MODIFIERS = { { "cmd", "⌘" }, { "ctrl", "⌃" }, { "alt", "⌥" }, { "shift", "⇧" } }

local KNOWN = {
  ["reload-config"] = "reload config",
  ["flatten-workspace-tree"] = "flatten tree",
  ["balance-sizes"] = "balance sizes",
  ["fullscreen"] = "fullscreen",
  ["close-all-windows-but-current"] = "close others",
  ["layout floating tiling"] = "toggle floating",
  ["layout tiles accordion"] = "toggle accordion",
  ["layout horizontal vertical"] = "toggle split",
}

-- "shift-h" → "⇧", "h"
local function split_key(key)
  local mods = ""
  for _, m in ipairs(MODIFIERS) do
    local rest, found = key:gsub("^" .. m[1] .. "%-", "")
    if found > 0 then
      mods, key = mods .. m[2], rest
    end
  end
  return mods, key
end

-- One command → a few words; nil for `mode main`, which only leaves the mode.
local function describe_command(command)
  if command == "mode main" then
    return nil
  end
  local name, arg = command:match("^(%S+)%s*(%S*)")
  if KNOWN[command] or KNOWN[name] then
    return KNOWN[command] or KNOWN[name]
  elseif name == "join-with" then
    return "join " .. arg
  elseif name == "mode" then
    return arg .. " mode"
  elseif name == "exec-and-forget" then
    local action, dir, step = command:match("bin/win (%a+) (%a+)%s*(%d*)")
    if action then
      return action .. " " .. dir .. (step ~= "" and " ×" .. step or "")
    end
    return (command:gsub("^exec%-and%-forget%s+", ""))
  end
  return command
end

-- "fullscreen; mode main" → "fullscreen"; "mode main" alone → "back"
local function describe(binding)
  local parts = {}
  for command in binding:gmatch("[^;]+") do
    local text = describe_command(command:match("^%s*(.-)%s*$"))
    if text then
      parts[#parts + 1] = text
    end
  end
  return #parts > 0 and table.concat(parts, ", ") or "back"
end

-- `config` maps key → commands ("fullscreen; mode main"), as
-- `aerospace config --get mode.<name>.binding --json` prints it.
function M.rows(config)
  local bindings = {}
  for key, value in pairs(config or {}) do
    if type(value) == "string" then
      bindings[#bindings + 1] = { key = key, text = describe(value) }
    end
  end
  table.sort(bindings, function(a, b)
    return a.key < b.key
  end)

  -- "resize left" / "resize down" / ... on h j k l (same modifiers) → one row.
  local groups, rows, taken = {}, {}, {}
  for _, b in ipairs(bindings) do
    local mods, key = split_key(b.key)
    local dir = DIRECTION_OF[key]
    local base, rest
    if dir then
      base, rest = b.text:match("^(.-)%s*" .. dir .. "(.*)$")
    end
    if base then
      local id = mods .. "|" .. base .. rest
      groups[id] = groups[id] or { mods = mods, text = base .. rest, keys = {} }
      groups[id].keys[dir] = b
    end
  end
  for _, group in pairs(groups) do
    local complete = true
    for _, dir in ipairs(DIRECTIONS) do
      complete = complete and group.keys[dir] ~= nil
    end
    if complete then
      for _, dir in ipairs(DIRECTIONS) do
        taken[group.keys[dir]] = true
      end
      local prefix = group.mods ~= "" and group.mods .. " " or ""
      rows[#rows + 1] = { keys = prefix .. "h j k l", text = group.text, order = 1 }
    end
  end

  -- Everything else, keys with the same description on one row.
  local by_text, singles = {}, {}
  for _, b in ipairs(bindings) do
    if not taken[b] then
      local mods, key = split_key(b.key)
      if not by_text[b.text] then
        by_text[b.text] = { keys = {}, text = b.text, order = b.text == "back" and 3 or 2 }
        singles[#singles + 1] = by_text[b.text]
      end
      table.insert(by_text[b.text].keys, mods .. key)
    end
  end
  for _, row in ipairs(singles) do
    rows[#rows + 1] = { keys = table.concat(row.keys, " "), text = row.text, order = row.order }
  end

  table.sort(rows, function(a, b)
    if a.order ~= b.order then
      return a.order < b.order
    end
    return a.keys < b.keys
  end)
  return rows
end

return M
