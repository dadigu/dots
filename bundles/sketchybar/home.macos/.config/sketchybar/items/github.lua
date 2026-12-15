-- Unread GitHub notifications (via `gh`). Click an entry to open it and mark
-- it read.
local theme = require("theme")
local badge = require("lib.badge")
local popup = require("lib.popup")
local notifications = require("lib.notifications")
local util = require("lib.util")
local colors, fonts, icons = theme.colors, theme.fonts, theme.icons

local github = badge.add("github", {
  position = "right",
  icon = { string = ":github:", font = fonts.app, color = colors.blue },
  label = { drawing = false },
  updates = "on",
  update_freq = 300,
  popup = { align = "center" },
})

local types = {
  Issue = { icon = icons.git.issue, color = colors.green, path = "issues" },
  PullRequest = { icon = icons.git.pull_request, color = colors.magenta, path = "pull" },
  Discussion = { icon = icons.git.discussion, color = colors.white, path = "discussions" },
  Commit = { icon = icons.git.commit, color = colors.white, path = "commit" },
  CheckSuite = { icon = icons.git.checksuite, color = colors.yellow },
}

local reasons = {
  mention = "Mentioned you",
  review_requested = "Review requested",
  assign = "Assigned to you",
  ci_activity = "CI activity",
  state_change = "State changed",
  comment = "New comment",
  author = "You authored",
  team_mention = "Team mentioned",
  subscribed = "Subscribed",
  approval_requested = "Approval requested",
}

local function web_url(n)
  local base = "https://github.com/" .. n.owner .. "/" .. n.repo
  local path = (types[n.type] or {}).path
  local number = n.api_url:match("(%d+)$")
  if path and number then
    return base .. "/" .. path .. "/" .. number
  end
  return base
end

local function render(n)
  local t = types[n.type] or { icon = icons.git.issue, color = colors.blue }
  local meta = reasons[n.reason] or n.reason
  local time = util.relative_time(n.updated)
  if time ~= "" then
    meta = (meta ~= "" and meta .. " · " or "") .. time
  end

  return {
    heading = {
      icon = {
        string = t.icon .. " " .. n.owner .. "/" .. n.repo,
        font = { style = "Bold", size = fonts.size.lg },
        color = t.color,
        padding_left = 10,
      },
      label = {
        string = meta,
        font = { size = fonts.size.xs },
        color = colors.grey,
        padding_left = 6,
        padding_right = 10,
      },
    },
    sub = {
      label = {
        string = util.truncate(n.title, 55),
        font = { style = "Semibold", size = fonts.size.md },
        color = colors.white,
        padding_left = 25,
        padding_right = 10,
      },
    },
    click = "gh api --method PATCH notifications/threads/" .. n.id .. " &>/dev/null & open '" .. web_url(n) .. "'",
  }
end

local fetch

local list = notifications.new(github.item, {
  prefix = "github",
  accent = colors.blue,
  open = { text = "Open on GitHub", url = "https://github.com/notifications" },
  render = render,
  on_clicked = function()
    fetch()
  end,
})

fetch = function()
  sbar.exec("gh api notifications", function(response)
    if type(response) ~= "table" or #response == 0 then
      github.hide()
      list.clear()
      return
    end

    local entries = {}
    for _, n in ipairs(response) do
      local subject, repo = n.subject or {}, n.repository or {}
      entries[#entries + 1] = {
        id = n.id or "",
        owner = (repo.owner or {}).login or "",
        repo = repo.name or "",
        type = subject.type or "",
        title = subject.title or "",
        reason = n.reason or "",
        api_url = subject.url or "",
        updated = n.updated_at or "",
      }
    end

    github.show(tostring(#entries), colors.blue, colors.white)
    list.set(entries)
  end)
end

github.item:subscribe({ "routine", "forced" }, fetch)
popup.attach(github.item)

return github
