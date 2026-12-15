-- What's on the bar, in order. Left and center read left → right; the right
-- side reads right → left (first group added sits at the screen edge).
local group = require("lib.group")

-- Left
require("items.apple")
require("items.workspaces")
require("items.wm_mode")
require("items.front_app")

-- Center
require("items.calendar")

-- Right
group("datetime", { require("items.datetime") })
group("battery", { require("items.battery") })
group("wifi", { require("items.wifi") })
group("volume", { require("items.volume") })
group("notifications", {
  require("items.github"),
  require("items.linear"),
  require("items.ferdium"),
  require("items.brew"),
})
