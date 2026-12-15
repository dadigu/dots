-- Next meeting, centered. Shows up SHOW_BEFORE_MIN minutes before it starts
-- and stays while it's running. Needs icalPal.
local theme = require("theme")
local badge = require("lib.badge")
local colors = theme.colors

local SHOW_BEFORE_MIN = 30
local MAX_TITLE = 20

local cal = badge.add("calendar", {
  position = "q",
  icon = { string = theme.icons.linear.calendar, color = colors.yellow },
  update_freq = 60,
  updates = "on",
  click_script = "open -a 'Calendar'",
})

-- First timed event that's ongoing or starts within the window.
local function next_event(events, now)
  for _, e in ipairs(events) do
    if e.all_day == 0 and e.sseconds and e.eseconds > now and (e.sseconds - now) / 60 <= SHOW_BEFORE_MIN then
      return e
    end
  end
end

local function update()
  sbar.exec("icalPal eventsRemaining -o json 2>/dev/null", function(events)
    local now = os.time()
    local e = type(events) == "table" and next_event(events, now)
    if not e then
      cal.hide()
      return
    end

    local title = e.title or "Event"
    if #title > MAX_TITLE then
      title = title:sub(1, MAX_TITLE - 2) .. ".."
    end

    local mins = (e.sseconds - now) / 60
    local when, color
    if mins <= 0 then
      when, color = math.floor((e.eseconds - now) / 60) .. "m left", colors.green
    elseif mins <= 5 then
      when, color = "in " .. math.ceil(mins) .. "m", colors.red
    elseif mins <= 15 then
      when, color = os.date("%H:%M", e.sseconds), colors.orange
    else
      when, color = os.date("%H:%M", e.sseconds), colors.yellow
    end

    cal.show(title .. "  ·  " .. when, color, colors.white)
  end)
end

cal.item:subscribe({ "routine", "forced", "system_woke" }, update)

return cal
