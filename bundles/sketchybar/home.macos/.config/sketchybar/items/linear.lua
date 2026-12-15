-- Unread Linear notifications. Needs LINEAR_API_KEY in .env in the dots repo (see
-- lib/env.lua); without it the widget isn't added. Click an entry to open it
-- and mark it read.
local theme = require("theme")
local badge = require("lib.badge")
local popup = require("lib.popup")
local notifications = require("lib.notifications")
local env = require("lib.env")
local util = require("lib.util")
local colors, fonts, icons = theme.colors, theme.fonts, theme.icons

if not env.has("LINEAR_API_KEY") then
  return nil
end

-- curl with the key fed through stdin, so it never shows up in argv or in
-- the item's click_script.
local function graphql(body)
  return string.format(
    [[printf 'Authorization: %%s\n' %s | curl -s --max-time 10 -H @- -H 'Content-Type: application/json' -d '%s' https://api.linear.app/graphql]],
    env.shell("LINEAR_API_KEY"),
    body
  )
end

local QUERY = graphql(
  [[{"query":"{ notifications(first: 30) { nodes { id type readAt createdAt actor { name } ... on IssueNotification { issue { identifier title url team { name } } } ... on ProjectNotification { projectUpdate { url user { name } } project { name url } } } } }"}]]
)

local function mark_read(id)
  return graphql(
    string.format(
      [[{"query":"mutation { notificationUpdate(id: \"%s\", input: { readAt: \"%s\" }) { success } }"}]],
      id,
      os.date("!%Y-%m-%dT%H:%M:%SZ")
    )
  )
end

local linear = badge.add("linear", {
  position = "right",
  icon = { string = ":linear:", font = fonts.app, color = colors.magenta },
  label = { drawing = false },
  updates = "on",
  update_freq = 300,
  popup = { align = "center" },
})

local types = {
  issueAssignment = { icon = icons.git.issue, color = colors.green, label = "Assigned to you" },
  issueMention = { icon = icons.linear.mention, color = colors.blue, label = "Mentioned you" },
  issueComment = { icon = icons.git.discussion, color = colors.white, label = "Commented" },
  issueNewComment = { icon = icons.git.discussion, color = colors.white, label = "Commented" },
  issueStatusChanged = { icon = icons.linear.status, color = colors.cyan, label = "Status changed" },
  issuePriorityChanged = { icon = icons.linear.priority, color = colors.orange, label = "Priority changed" },
  issueBlocking = { icon = icons.linear.blocking, color = colors.red, label = "Blocking" },
  issueUnblocked = { icon = icons.linear.status, color = colors.green, label = "Unblocked" },
  issueDue = { icon = icons.linear.calendar, color = colors.orange, label = "Due soon" },
  issueCreated = { icon = icons.git.issue, color = colors.green, label = "Created" },
  projectUpdateMentionPrompt = { icon = icons.linear.mention, color = colors.blue, label = "Mentioned you" },
  projectUpdateCreated = { icon = icons.linear.project, color = colors.magenta, label = "New update" },
  projectUpdateNewComment = { icon = icons.git.discussion, color = colors.white, label = "Replied" },
}

local function render(n)
  local t = types[n.type] or { icon = icons.linear.project, color = colors.magenta, label = "Update" }
  local sub = t.label
  if n.actor ~= "" then
    sub = n.actor .. " · " .. sub
  end
  sub = sub .. " · " .. util.relative_time(n.created)

  return {
    heading = {
      icon = {
        string = t.icon,
        font = { style = "Bold", size = fonts.size.lg },
        color = t.color,
        padding_left = 10,
        padding_right = 6,
      },
      label = {
        string = util.truncate(n.title, 45),
        font = { style = "Bold", size = fonts.size.lg },
        color = colors.white,
        padding_right = 10,
      },
    },
    sub = {
      label = {
        string = sub,
        font = { style = "Semibold", size = fonts.size.md },
        color = colors.grey,
        padding_left = 35,
        padding_right = 10,
      },
    },
    click = mark_read(n.id) .. " &>/dev/null & open '" .. n.url .. "'",
  }
end

local fetch

local list = notifications.new(linear.item, {
  prefix = "linear",
  accent = colors.magenta,
  open = { text = "Open on Linear", url = "https://linear.app" },
  render = render,
  on_clicked = function()
    fetch()
  end,
})

local function parse(response)
  local entries = {}
  for _, n in ipairs(response.data.notifications.nodes) do
    if not n.readAt then
      local entry = {
        id = n.id or "",
        type = n.type or "",
        actor = n.actor and n.actor.name or "",
        created = n.createdAt or "",
      }
      if n.issue then
        entry.title, entry.url = n.issue.title or "", n.issue.url or ""
      elseif n.project then
        entry.title = n.project.name or ""
        entry.url = (n.projectUpdate and n.projectUpdate.url) or n.project.url or ""
      end
      if entry.title then
        entries[#entries + 1] = entry
      end
    end
  end
  return entries
end

fetch = function()
  sbar.exec(QUERY, function(response)
    local ok = type(response) == "table" and response.data and response.data.notifications
    local entries = ok and parse(response) or {}
    if #entries == 0 then
      linear.hide()
      list.clear()
      return
    end
    linear.show(tostring(#entries), colors.magenta, colors.white)
    list.set(entries)
  end)
end

linear.item:subscribe({ "routine", "forced" }, fetch)
popup.attach(linear.item)

return linear
