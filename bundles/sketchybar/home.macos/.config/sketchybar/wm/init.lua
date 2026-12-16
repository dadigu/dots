-- Window-manager adapter: `require("wm")` returns the adapter for whichever
-- WM is running (Aerospace wins if both are), or nil if neither is.
-- Switching WMs: start the other one and `sketchybar --reload` (Aerospace's
-- after-startup-command already does this).
--
-- Every adapter has the same shape:
--
--   name          "yabai" | "aerospace"
--   item_type     sketchybar item type for workspace pills
--   workspaces()  → { { id = "1", pin = {...} }, ... }
--                 `pin` holds the props that put a pill on the right screen.
--   focus(id)     → shell command that focuses workspace `id`
--   send(id)      → shell command that moves the focused window to workspace `id`
--   step(dir)     → shell command that goes to the "next" / "prev" workspace
--                 on the monitor under the mouse, or nil if the WM can't
--   watch(pills, on)
--                 wires WM events to callbacks:
--                   on.selected(id, state)  state: "focused", "visible" (on
--                                           another monitor) or nil
--                   on.apps(id, { "App", ... })  apps with windows in it
--                   on.moved(id, pin)       workspace moved to another screen
--                   on.layout(id, kind)     kind: "accordion", "floating",
--                                           "fullscreen" (focused window) or nil
--   float(title, command)
--                 → shell command that runs `command` (which opens a window
--                   titled `title`) so that window floats.
local function running(process)
  local handle = io.popen("pgrep -ix " .. process .. " >/dev/null 2>&1; echo $?")
  if not handle then
    return false
  end
  local result = handle:read("*a")
  handle:close()
  return (result or ""):match("^0") ~= nil
end

if running("AeroSpace") then
  return require("wm.aerospace")
elseif running("yabai") then
  return require("wm.yabai")
end
return nil
