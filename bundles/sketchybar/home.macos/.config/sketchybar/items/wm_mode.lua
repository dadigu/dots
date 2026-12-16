-- Aerospace binding mode (resize, service, ...) as a pill next to the
-- workspaces; hidden in the main mode. bin/aerospace-events triggers
-- `aerospace_mode_change` with MODE set whenever it switches mode.
local theme = require("theme")
local badge = require("lib.badge")
local wm = require("wm")
local colors, fonts = theme.colors, theme.fonts

if not (wm and wm.name == "aerospace") then
  return
end

local mode_colors = { resize = colors.orange, service = colors.blue }

local mode = badge.add("wm.mode", {
  icon = { drawing = false },
  label = { font = { style = "Bold", size = fonts.size.sm }, padding_left = 10, padding_right = 10 },
  background = theme.pill({ color = colors.orange }),
  updates = true,
})

sbar.add("event", "aerospace_mode_change")
mode.item:subscribe("aerospace_mode_change", function(env)
  local name = env.MODE or "main"
  if name == "main" then
    mode.hide()
  else
    mode.item:set({ background = { color = mode_colors[name] or colors.magenta } })
    mode.show(name:upper(), colors.base)
  end
end)

return mode
