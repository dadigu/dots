-- yabai: workspaces are macOS spaces. sketchybar's native `space` items track
-- them (and which screen they're on) by themselves; spaces that don't exist
-- simply aren't drawn.
local M = { name = "yabai", item_type = "space" }

local MAX_SPACES = 10

function M.workspaces()
  local list = {}
  for i = 1, MAX_SPACES do
    list[i] = { id = tostring(i), pin = { space = i } }
  end
  return list
end

function M.focus(id)
  return "yabai -m space --focus " .. id
end

function M.send(id)
  return "yabai -m window --space " .. id
end

function M.step()
  return nil
end

function M.watch(pills, on)
  for id, pill in pairs(pills) do
    pill:subscribe("space_change", function(env)
      on.selected(id, env.SELECTED == "true" and "focused" or nil)
    end)
  end

  local observer = sbar.add("item", "wm.observer", { drawing = false, updates = true })
  observer:subscribe("space_windows_change", function(env)
    local apps = {}
    for app in pairs(env.INFO.apps) do
      apps[#apps + 1] = app
    end
    on.apps(tostring(env.INFO.space), apps)
  end)
end

-- Temporary rule: float + place windows with this title, open, then drop it.
function M.float(title, command)
  return string.format(
    "yabai -m rule --add label=%s title='%s' manage=off grid=10:8:1:1:6:8 && %s && sleep 2 && yabai -m rule --remove %s",
    title,
    title,
    command,
    title
  )
end

return M
