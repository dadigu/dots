local spacing = require("theme").spacing

local datetime = sbar.add("item", "datetime", {
  position = "right",
  update_freq = 30,
  icon = { padding_left = spacing.inset, font = { style = "Heavy" } },
  label = { padding_right = spacing.inset, align = "right" },
  click_script = "open -a 'Calendar'",
})

datetime:subscribe({ "forced", "routine", "system_woke" }, function()
  datetime:set({ icon = os.date("%d %b"), label = os.date("%H:%M") })
end)

return datetime
