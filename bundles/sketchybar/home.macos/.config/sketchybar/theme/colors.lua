-- Catppuccin Macchiato. Styles (theme/styles/) decide where each one goes.
local colors = {
  -- accents
  red = 0xffed8796,
  orange = 0xfff5a97f,
  yellow = 0xffeed49f,
  green = 0xffa6da95,
  cyan = 0xff91d7e3,
  blue = 0xff8aadf4,
  lavender = 0xffb7bdf8,
  magenta = 0xffc6a0f6, -- mauve

  -- text
  white = 0xffcad3f5,
  grey = 0xff939ab7, -- overlay2
  dim = 0xff6e738d, -- overlay0

  -- surfaces, darkest → lightest
  black = 0xff181926, -- crust
  mantle = 0xff1e2030,
  base = 0xff24273a,
  surface0 = 0xff363a4f,
  surface1 = 0xff494d64,

  transparent = 0x00000000,

  popup = { bg = 0xc024273a, border = 0xff939ab7 },
}

-- Return `color` with its alpha channel replaced (alpha in 0..1).
function colors.with_alpha(color, alpha)
  if alpha > 1.0 or alpha < 0.0 then
    return color
  end
  return (color & 0x00ffffff) | (math.floor(alpha * 255.0) << 24)
end

return colors
