-- Paged notification list inside a widget's popup (GitHub, Linear).
--
--   local list = notifications.new(item, {
--     prefix = "github",            -- item names + custom event names
--     accent = colors.blue,          -- "Next" and "Open on …" links
--     open = { text = "Open on GitHub", url = "https://github.com/notifications" },
--     render = function(entry) return { heading = {...}, sub = {...}, click = "shell" } end,
--     on_clicked = function() ... end, -- runs 10s after an entry was clicked
--   })
--   list.set(entries)  -- re-render from page 1
--   list.clear()
local theme = require("theme")
local colors, fonts, spacing = theme.colors, theme.fonts, theme.spacing

local PER_PAGE = 10

local M = {}

local function merge(base, extra)
  for k, v in pairs(extra or {}) do
    base[k] = v
  end
  return base
end

function M.new(parent, opts)
  local prefix = opts.prefix
  local position = "popup." .. parent.name
  local pattern = "/" .. prefix .. "\\.n\\..*/"
  local next_event = prefix .. "_next_page"
  local clicked_event = prefix .. "_notification_clicked"
  local close = "sketchybar --set " .. parent.name .. " popup.drawing=off"

  local entries, page = {}, 1
  local list = {}

  local function row(name, props)
    sbar.add(
      "item",
      prefix .. ".n." .. name,
      merge({
        position = position,
        background = { color = colors.transparent, border_width = 0 },
      }, props)
    )
  end

  local function render()
    sbar.remove(pattern)
    if #entries == 0 then
      return
    end
    local total = math.ceil(#entries / PER_PAGE)
    page = math.min(page, total)
    local first = (page - 1) * PER_PAGE + 1

    for i = first, math.min(first + PER_PAGE - 1, #entries) do
      local r = opts.render(entries[i])
      local click = r.click .. "; " .. close .. "; sketchybar --trigger " .. clicked_event
      row("h" .. i, {
        icon = r.heading.icon,
        label = r.heading.label,
        padding_left = 0,
        padding_right = 0,
        click_script = click,
      })
      row("t" .. i, {
        icon = { drawing = false },
        label = r.sub.label,
        y_offset = 15,
        padding_left = 0,
        padding_right = 0,
        click_script = click,
      })
    end

    if total > 1 then
      row("page", {
        icon = {
          string = "Page " .. page .. "/" .. total,
          font = { size = fonts.size.xs },
          color = colors.grey,
          padding_left = 10,
        },
        label = {
          string = "Next " .. theme.icons.next,
          font = { size = fonts.size.xs, style = "Semibold" },
          color = opts.accent,
          padding_left = 8,
          padding_right = 10,
        },
        y_offset = 8,
        click_script = "sketchybar --trigger " .. next_event,
      })
    end

    row("open", {
      icon = {
        string = theme.icons.globe .. "  " .. opts.open.text,
        font = { size = fonts.size.xs },
        color = opts.accent,
        width = spacing.popup.wide,
        align = "center",
      },
      label = { drawing = false },
      y_offset = 8,
      click_script = "open '" .. opts.open.url .. "'; " .. close,
    })
  end

  sbar.add("event", next_event)
  parent:subscribe(next_event, function()
    page = (page % math.ceil(#entries / PER_PAGE)) + 1
    render()
  end)

  sbar.add("event", clicked_event)
  parent:subscribe(clicked_event, function()
    sbar.delay(10, opts.on_clicked)
  end)

  function list.set(new_entries)
    entries, page = new_entries, 1
    render()
  end

  function list.clear()
    entries = {}
    sbar.remove(pattern)
  end

  return list
end

return M
