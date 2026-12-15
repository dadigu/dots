-- Two items: glyph (click = mute) and percentage. Scroll on either changes
-- the volume.
local theme = require("theme")
local colors, fonts, icons = theme.colors, theme.fonts, theme.icons

local volume_percent = sbar.add("item", "volume.percent", {
  position = "right",
  icon = { drawing = false },
  label = {
    string = "??%",
    width = 40,
    align = "right",
    padding_left = -1,
  },
})

local volume_icon = sbar.add("item", "volume.icon", {
  position = "right",
  padding_right = -1,
  icon = {
    string = icons.volume._100,
    width = 0,
    align = "left",
    color = colors.grey,
    font = { style = "Regular" },
  },
  label = {
    width = 25,
    align = "left",
    font = { style = "Regular", size = fonts.size.lg },
  },
})

volume_percent:subscribe("volume_change", function(env)
  local volume = tonumber(env.INFO)
  local icon = icons.volume._0
  if volume > 60 then
    icon = icons.volume._100
  elseif volume > 30 then
    icon = icons.volume._66
  elseif volume > 10 then
    icon = icons.volume._33
  elseif volume > 0 then
    icon = icons.volume._10
  end

  local lead = ""
  if volume < 10 then
    lead = "0"
  end

  volume_icon:set({
    label = { string = icon, color = volume == 0 and colors.red or colors.white },
  })
  volume_percent:set({
    label = { string = lead .. volume .. "%", drawing = volume > 0 },
  })
end)

local function volume_scroll(env)
  local delta = env.INFO.delta
  sbar.exec('osascript -e "set volume output volume (output volume of (get volume settings) + ' .. delta * 10.0 .. ')"')
end

volume_icon:subscribe("mouse.scrolled", volume_scroll)
volume_percent:subscribe("mouse.scrolled", volume_scroll)

volume_icon:subscribe("mouse.clicked", function(env)
  sbar.exec("osascript -e 'output muted of (get volume settings)'", function(muted)
    if muted:gsub("%s+", "") == "true" then
      sbar.exec("osascript -e 'set volume output muted false'")
      volume_icon:set({ label = { color = colors.white } })
      volume_percent:set({ label = { drawing = true } })
    else
      sbar.exec("osascript -e 'set volume output muted true'")
      volume_icon:set({ label = { color = colors.red } })
      volume_percent:set({ label = { drawing = false } })
    end
  end)
end)

return { volume_icon, volume_percent }
