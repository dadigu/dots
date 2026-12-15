-- Ferdium's unread badge (from its Dock badge label).
local theme = require("theme")
local badge = require("lib.badge")
local trim = require("lib.util").trim
local colors = theme.colors

local READ_BADGE = [[lsappinfo -all info -only StatusLabel 'Ferdium' | sed -nr 's/.*"label"="([^"]*)".*/\1/p']]

local ferdium = badge.add("ferdium", {
  position = "right",
  icon = { string = theme.icons.bell, color = colors.red },
  update_freq = 30,
  updates = "on",
  click_script = "open -a 'Ferdium'",
})

ferdium.item:subscribe({ "routine", "forced", "system_woke" }, function()
  sbar.exec(READ_BADGE, function(label)
    local n = tonumber(trim(type(label) == "string" and label or ""))
    if not n or n == 0 then
      ferdium.hide()
    else
      ferdium.show(tostring(n), colors.red, colors.white)
    end
  end)
end)

return ferdium
