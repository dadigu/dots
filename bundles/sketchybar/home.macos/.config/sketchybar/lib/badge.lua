-- An item that stays hidden until it has something to say (a count, an
-- upcoming event), then slides in. Used by the calendar event and the
-- notification widgets.
local colors = require("theme").colors

local M = {}

-- Slide down + fade in.
local function animate_in(item, icon_color, label_color)
  item:set({
    drawing = true,
    y_offset = -20,
    icon = { color = colors.with_alpha(icon_color, 0.0) },
    label = { color = colors.with_alpha(label_color, 0.0) },
  })
  sbar.animate("tanh", 20, function()
    item:set({ y_offset = 0, icon = { color = icon_color }, label = { color = label_color } })
  end)
end

-- Returns { item, name, show(text, icon_color, label_color), hide() }.
-- `label_color` defaults to `icon_color`.
function M.add(name, props)
  props.drawing = false
  local item = sbar.add("item", name, props)
  local visible = false
  local badge = { item = item, name = item.name }

  function badge.show(text, icon_color, label_color)
    item:set({ label = { string = text, drawing = true } })
    if visible then
      item:set({ icon = { color = icon_color } })
    else
      animate_in(item, icon_color, label_color or icon_color)
      visible = true
    end
  end

  function badge.hide()
    item:set({ drawing = false })
    visible = false
  end

  return badge
end

return M
