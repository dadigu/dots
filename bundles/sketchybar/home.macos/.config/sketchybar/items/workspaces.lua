-- One pill per workspace: number + app glyphs of its windows. Which
-- workspaces exist and where they show comes from the WM adapter (wm/).
local theme = require("theme")
local app_icons = require("lib.app_icons")
local wm = require("wm")
local fonts, spacing = theme.fonts, theme.spacing
local look = theme.style.workspace

if not wm then
  return
end

local function with(pin, props)
  for k, v in pairs(pin) do
    props[k] = v
  end
  return props
end

-- Unfocused / focused pill backgrounds in the active style.
local normal = theme.pill()
local focused = theme.pill()
for k, v in pairs(look.focused or {}) do
  focused[k] = v
end

local pills, gaps = {}, {}

for _, ws in ipairs(wm.workspaces()) do
  pills[ws.id] = sbar.add(
    wm.item_type,
    "workspace." .. ws.id,
    with(ws.pin, {
      icon = {
        string = ws.id,
        padding_left = spacing.workspace,
        padding_right = spacing.workspace,
        color = look.icon.color,
        highlight_color = look.icon.highlight,
      },
      label = {
        padding_right = spacing.workspace,
        color = look.label.color,
        highlight_color = look.label.highlight,
        font = fonts.app,
        drawing = false,
      },
      padding_left = spacing.tight,
      padding_right = spacing.tight,
      background = normal,
      click_script = wm.focus(ws.id),
    })
  )
  gaps[ws.id] = sbar.add(wm.item_type, "workspace." .. ws.id .. ".gap", with(ws.pin, { script = "", width = look.gap }))
end

local last_line = {}

wm.watch(pills, {
  selected = function(id, selected)
    pills[id]:set({
      icon = { highlight = selected },
      label = { highlight = selected },
      background = selected and focused or normal,
    })
  end,

  apps = function(id, apps)
    local line = app_icons.line(apps)
    if last_line[id] == line then
      return
    end
    last_line[id] = line
    sbar.animate("tanh", 10, function()
      pills[id]:set({ label = { string = line, drawing = #apps > 0 } })
    end)
  end,

  moved = function(id, pin)
    pills[id]:set(pin)
    gaps[id]:set(pin)
  end,
})

return pills
