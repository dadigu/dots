local theme = require("theme")
local colors, fonts, spacing = theme.colors, theme.fonts, theme.spacing

local M = {}

-- Click toggles the popup, moving the mouse away closes it. `on_open` runs
-- each time it opens (to refresh what's inside).
function M.attach(item, on_open)
  item:subscribe("mouse.clicked", function()
    local open = item:query().popup.drawing == "on"
    item:set({ popup = { drawing = not open } })
    if not open and on_open then
      on_open()
    end
  end)
  item:subscribe("mouse.exited.global", function()
    item:set({ popup = { drawing = false } })
  end)
end

-- Header row: icon + big bold label, centered.
function M.header(parent, icon)
  return sbar.add("item", {
    position = "popup." .. parent.name,
    icon = { string = icon },
    width = spacing.popup.width,
    align = "center",
    label = {
      font = { style = "Bold", size = fonts.size.xl },
      max_chars = 18,
      string = "????????????",
    },
  })
end

-- Info row: grey label on the left, value on the right.
function M.row(parent, label, placeholder)
  return sbar.add("item", {
    position = "popup." .. parent.name,
    icon = {
      align = "left",
      string = label,
      width = spacing.popup.width / 2,
      color = colors.grey,
      font = { size = fonts.size.sm },
    },
    label = {
      string = placeholder or "—",
      width = spacing.popup.width / 2,
      align = "right",
    },
  })
end

return M
