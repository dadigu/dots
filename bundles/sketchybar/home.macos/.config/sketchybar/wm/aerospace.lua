-- Aerospace: workspaces come from aerospace.toml, each living on one monitor
-- ([workspace-to-monitor-force-assignment]). Everything is read live from the
-- aerospace CLI, so changing the config changes the bar.
--
-- 1-6 always exist (persistent-workspaces); 7-9 only while in use, so their
-- pills are created up front and hidden until the workspace shows up.
--
-- Events: aerospace.toml's exec-on-workspace-change triggers
-- `aerospace_workspace_change` with FOCUSED_WORKSPACE set.
local trim = require("lib.util").trim

local M = { name = "aerospace", item_type = "item" }

-- The monitor id AppKit uses is the same numbering sketchybar's `display` uses.
local WORKSPACES = "aerospace list-workspaces --all --format '%{workspace}|%{monitor-appkit-nsscreen-screens-id}'"
local WINDOWS = "aerospace list-windows --all --format '%{workspace}|%{app-name}'"

local EXTRA = { "7", "8", "9" }

-- "1|2\n3|1\n" → { { id = "1", pin = { display = "2", drawing = true } }, ... }
-- followed by any of EXTRA that don't exist, hidden.
local function parse_workspaces(output)
  local list, seen = {}, {}
  for line in (output or ""):gmatch("[^\r\n]+") do
    local id, display = line:match("^(.-)|(%d*)$")
    if id and id ~= "" then
      seen[id] = true
      list[#list + 1] = { id = id, pin = { display = display ~= "" and display or "active", drawing = true } }
    end
  end
  for _, id in ipairs(EXTRA) do
    if not seen[id] then
      list[#list + 1] = { id = id, pin = { drawing = false } }
    end
  end
  return list
end

function M.workspaces()
  local handle = io.popen(WORKSPACES .. " 2>/dev/null")
  if not handle then
    return {}
  end
  local output = handle:read("*a")
  handle:close()
  return parse_workspaces(output)
end

function M.focus(id)
  return "aerospace workspace " .. id
end

function M.watch(pills, on)
  sbar.add("event", "aerospace_workspace_change")

  local function select(focused)
    for id in pairs(pills) do
      on.selected(id, id == focused)
    end
  end

  local function refresh_apps()
    sbar.exec(WINDOWS, function(output)
      local apps = {}
      for id in pairs(pills) do
        apps[id] = {}
      end
      for line in (type(output) == "string" and output or ""):gmatch("[^\r\n]+") do
        local ws, app = line:match("^(.-)|(.*)$")
        if ws and apps[ws] then
          table.insert(apps[ws], trim(app))
        end
      end
      for id, list in pairs(apps) do
        on.apps(id, list)
      end
    end)
  end

  local function refresh_screens()
    sbar.exec(WORKSPACES, function(output)
      for _, ws in ipairs(parse_workspaces(type(output) == "string" and output or "")) do
        if pills[ws.id] then
          on.moved(ws.id, ws.pin)
        end
      end
    end)
  end

  -- Polling catches windows that open or move without a focus change.
  local observer = sbar.add("item", "wm.observer", { drawing = false, updates = true, update_freq = 5 })
  observer:subscribe("aerospace_workspace_change", function(env)
    select(env.FOCUSED_WORKSPACE or "")
    refresh_apps()
    refresh_screens() -- move-workspace-to-monitor fires no display_change
  end)
  observer:subscribe({ "routine", "front_app_switched" }, refresh_apps)
  observer:subscribe("display_change", refresh_screens)

  sbar.exec("aerospace list-workspaces --focused", function(focused)
    select(trim(type(focused) == "string" and focused or ""))
    refresh_apps()
  end)
end

-- aerospace.toml floats windows by title (see its on-window-detected rules),
-- so nothing to do here but open it.
function M.float(_, command)
  return command
end

return M
