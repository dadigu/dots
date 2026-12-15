-- Bar geometry and the defaults every item inherits.
local theme = require("theme")
local colors, fonts, spacing, style = theme.colors, theme.fonts, theme.spacing, theme.style
local bar = style.bar

sbar.bar({
  height = bar.height,
  color = bar.color,
  blur_radius = bar.blur,
  padding_left = spacing.edge,
  padding_right = spacing.edge,
})

sbar.default({
  updates = "when_shown",
  icon = {
    font = { family = fonts.text, style = "Bold", size = fonts.size.lg },
    color = colors.white,
    padding_left = spacing.text,
    padding_right = spacing.text,
    background = { image = { corner_radius = style.pill.radius } },
  },
  label = {
    font = { family = fonts.text, style = "Semibold", size = fonts.size.md },
    color = colors.white,
    padding_left = spacing.text,
    padding_right = spacing.text,
  },
  background = {
    height = style.pill.height,
    corner_radius = style.pill.radius,
    border_width = 0,
    image = { corner_radius = style.pill.radius },
  },
  popup = {
    background = {
      border_width = spacing.popup.border,
      corner_radius = style.pill.radius,
      border_color = colors.popup.border,
      color = colors.popup.bg,
      shadow = { drawing = true },
    },
    blur_radius = spacing.popup.blur,
  },
  padding_left = spacing.item,
  padding_right = spacing.item,
  scroll_texts = true,
})
