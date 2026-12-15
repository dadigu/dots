-- Outdated Homebrew packages. Click opens lazybrew (floating) on its
-- Outdated panel and hides the badge until the next check.
local theme = require("theme")
local badge = require("lib.badge")
local wm = require("wm")
local colors = theme.colors

local CHECK_EVERY = 2 * 60 * 60

-- --input types "4" at startup to land on the Outdated panel.
local open_lazybrew = "open -na Ghostty.app --args --title=lazybrew --input=raw:4 -e lazybrew"

local brew = badge.add("brew", {
  position = "right",
  icon = { string = theme.icons.package, color = colors.yellow },
  update_freq = CHECK_EVERY,
  updates = "on",
  click_script = wm and wm.float("lazybrew", open_lazybrew) or open_lazybrew,
})

local function update()
  sbar.exec([[/bin/zsh -c "brew outdated -q 2>/dev/null | wc -l | tr -d ' '"]], function(count)
    local n = tonumber(count) or 0
    if n == 0 then
      brew.hide()
    else
      brew.show(tostring(n), colors.yellow)
    end
  end)
end

brew.item:subscribe({ "routine", "forced", "system_woke" }, update)
brew.item:subscribe("mouse.clicked", brew.hide)

return brew
