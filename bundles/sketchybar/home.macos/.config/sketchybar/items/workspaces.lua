-- One pill per workspace: number + app glyphs of its windows. Which
-- workspaces exist and where they show comes from the WM adapter (wm/).
-- The focused pill also shows the focused window's layout when it isn't plain
-- tiling. Click: go there; right-click: send the focused window there; scroll:
-- step through the workspaces on that monitor.
local theme = require("theme")
local app_icons = require("lib.app_icons")
local wm = require("wm")
local fonts, spacing, icons = theme.fonts, theme.spacing, theme.icons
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

-- Pill backgrounds in the active style, by state.
local backgrounds = { normal = theme.pill(), focused = theme.pill(), visible = theme.pill() }
for _, state in ipairs({ "focused", "visible" }) do
  for k, v in pairs(look[state] or {}) do
    backgrounds[state][k] = v
  end
end

local function on_click(id)
  return string.format('if [ "$BUTTON" = right ]; then %s; else %s; fi', wm.send(id), wm.focus(id))
end

-- One step per scroll, however many events a trackpad sends.
local scrolling = false
local function on_scroll(env)
  local delta = tonumber(env.INFO and env.INFO.delta) or 0
  if scrolling or delta == 0 then
    return
  end
  local command = wm.step(delta > 0 and "prev" or "next")
  if not command then
    return
  end
  scrolling = true
  sbar.exec(command)
  sbar.delay(0.3, function()
    scrolling = false
  end)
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
      background = backgrounds.normal,
      click_script = on_click(ws.id),
    })
  )
  pills[ws.id]:subscribe("mouse.scrolled", on_scroll)
  gaps[ws.id] = sbar.add(wm.item_type, "workspace." .. ws.id .. ".gap", with(ws.pin, { script = "", width = look.gap }))
end

local last_line, last_kind = {}, {}

wm.watch(pills, {
  selected = function(id, state)
    pills[id]:set({
      icon = { highlight = state == "focused" },
      label = { highlight = state == "focused" },
      background = backgrounds[state or "normal"],
    })
  end,

  layout = function(id, kind)
    if last_kind[id] == (kind or false) then
      return
    end
    last_kind[id] = kind or false
    pills[id]:set({ icon = { string = kind and (id .. "  " .. icons.layout[kind]) or id } })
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
