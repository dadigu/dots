local theme = require("theme")
local fonts, spacing = theme.fonts, theme.spacing

sbar.add("item", "apple.lead", { width = spacing.item })

local apple = sbar.add("item", "apple", {
  icon = {
    string = theme.icons.apple,
    font = { size = fonts.size.xl },
    padding_left = spacing.inset,
    padding_right = spacing.inset,
  },
  label = { drawing = false },
  background = theme.pill(),
  padding_left = spacing.tight,
  padding_right = spacing.tight,
  click_script = "open -a 'System Settings'",
})

sbar.add("item", "apple.gap", { width = spacing.section })

return apple
