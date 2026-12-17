-- Aerospace binding mode (resize, service, ...) as a pill next to the
-- workspaces, with the mode's keys in a popup under it; both hidden in the
-- main mode. bin/aerospace-events triggers `aerospace_mode_change` with MODE
-- set whenever it switches mode. The keys are read from the live config, so
-- they follow aerospace.toml.
local theme = require("theme")
local badge = require("lib.badge")
local mode_keys = require("lib.mode_keys")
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
  popup = { align = "left", height = 26 },
  updates = true,
})

-- Popup rows, created as needed and reused; extra ones are hidden.
local rows = {}
local function row(i)
  if not rows[i] then
    rows[i] = sbar.add("item", "wm.mode.key." .. i, {
      position = "popup." .. mode.name,
      icon = { width = 90, font = { style = "Bold", size = fonts.size.md } },
      label = { color = colors.white, font = { size = fonts.size.md } },
    })
  end
  return rows[i]
end

local current = "main"

local function show_keys(name, color)
  sbar.exec("aerospace config --get mode." .. name .. ".binding --json", function(output)
    if current ~= name then
      return -- left the mode before the keys came back
    end
    local list = mode_keys.rows(type(output) == "table" and output or {}) -- sbar.exec parses JSON output
    for i, r in ipairs(list) do
      row(i):set({ drawing = true, icon = { string = r.keys, color = color }, label = { string = r.text } })
    end
    for i = #list + 1, #rows do
      rows[i]:set({ drawing = false })
    end
    mode.item:set({ popup = { drawing = #list > 0 } })
  end)
end

sbar.add("event", "aerospace_mode_change")
mode.item:subscribe("aerospace_mode_change", function(env)
  local name = env.MODE or "main"
  current = name
  if name == "main" then
    mode.item:set({ popup = { drawing = false } })
    mode.hide()
  else
    local color = mode_colors[name] or colors.magenta
    mode.item:set({ background = { color = color } })
    mode.show(name:upper(), colors.base)
    show_keys(name, color)
  end
end)

return mode
