-- Aerospace: workspaces come from aerospace.toml, each living on one monitor
-- ([workspace-to-monitor-force-assignment]). Everything is read live from the
-- aerospace CLI, so changing the config changes the bar.
--
-- 1-6 always exist (persistent-workspaces); 7-9 only while in use, so their
-- pills are created up front and hidden until the workspace shows up.
--
-- Events: bin/aerospace-events forwards AeroSpace's event stream as
-- `aerospace_workspace_change` (FOCUSED_WORKSPACE set), `aerospace_mode_change`
-- (MODE set) and `aerospace_windows_change`.
local trim = require("lib.util").trim

local M = { name = "aerospace", item_type = "item" }

-- The monitor id AppKit uses is the same numbering sketchybar's `display` uses.
local WORKSPACES = "aerospace list-workspaces --all --format '%{workspace}|%{monitor-appkit-nsscreen-screens-id}'"
local WINDOWS = "aerospace list-windows --all --format '%{workspace}|%{app-name}'"
local VISIBLE = "aerospace list-workspaces --monitor all --visible"
local FOCUSED_WINDOW = "aerospace list-windows --focused --format '%{workspace}|%{window-layout}|%{window-is-fullscreen}'"
local EVENTS = os.getenv("HOME") .. "/.config/sketchybar/bin/aerospace-events"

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

function M.send(id)
  return "aerospace move-node-to-workspace " .. id
end

-- The bar sits on the monitor under the mouse, which is the one bin/ws steps through.
function M.step(direction)
  return os.getenv("HOME") .. "/.config/aerospace/bin/ws " .. direction
end

function M.watch(pills, on)
  sbar.add("event", "aerospace_workspace_change")
  sbar.add("event", "aerospace_windows_change")

  local function lines(output)
    return (type(output) == "string" and output or ""):gmatch("[^\r\n]+")
  end

  -- Focused workspace, plus the ones showing on the other monitors.
  local function select(focused)
    sbar.exec(VISIBLE, function(output)
      local visible = {}
      for id in lines(output) do
        visible[trim(id)] = true
      end
      for id in pairs(pills) do
        on.selected(id, (id == focused and "focused") or (visible[id] and "visible") or nil)
      end
    end)
  end

  local function refresh_apps()
    sbar.exec(WINDOWS, function(output)
      local apps = {}
      for id in pairs(pills) do
        apps[id] = {}
      end
      for line in lines(output) do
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

  -- The focused window's layout, when it isn't plain tiling.
  local function refresh_layout()
    sbar.exec(FOCUSED_WINDOW, function(output)
      local ws, layout, fullscreen = trim(type(output) == "string" and output or ""):match("^(.-)|(.-)|(.*)$")
      local kind
      if fullscreen == "true" then
        kind = "fullscreen"
      elseif layout == "floating" then
        kind = "floating"
      elseif layout and layout:match("accordion") then
        kind = "accordion"
      end
      for id in pairs(pills) do
        on.layout(id, id == ws and kind or nil)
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

  local function refresh_windows()
    refresh_apps()
    refresh_layout()
  end

  -- Polling catches what no event reports (a window closing without a focus change).
  local observer = sbar.add("item", "wm.observer", { drawing = false, updates = true, update_freq = 30 })
  observer:subscribe("aerospace_workspace_change", function(env)
    select(env.FOCUSED_WORKSPACE or "")
    refresh_windows()
    refresh_screens() -- move-workspace-to-monitor fires no display_change
  end)
  observer:subscribe({ "aerospace_windows_change", "routine" }, refresh_windows)
  observer:subscribe("display_change", refresh_screens)

  sbar.exec("aerospace list-workspaces --focused", function(focused)
    select(trim(type(focused) == "string" and focused or ""))
    refresh_windows()
  end)

  os.execute("'" .. EVENTS .. "' >/dev/null 2>&1 &")
end

-- aerospace.toml floats windows by title (see its on-window-detected rules),
-- so nothing to do here but open it.
function M.float(_, command)
  return command
end

return M
