local theme = require("theme")
local app_icons = require("lib.app_icons")
local colors, fonts = theme.colors, theme.fonts

local chevron = sbar.add("item", "front_app.chevron", {
  display = "active",
  icon = {
    string = "❯",
    font = { style = "Bold", size = fonts.size.xl },
    color = colors.magenta,
    padding_left = 4,
    padding_right = 0,
  },
  label = { drawing = false },
})

local front_app = sbar.add("item", "front_app", {
  display = "active",
  icon = { font = fonts.app },
  updates = true,
})

front_app:subscribe("front_app_switched", function(env)
  front_app:set({
    icon = { string = app_icons.lookup(env.INFO) },
    label = { string = env.INFO },
  })
end)

return { chevron, front_app }
