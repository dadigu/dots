local M = {}

function M.trim(s)
  return ((s or ""):match("^%s*(.-)%s*$"))
end

function M.truncate(s, max)
  if #s <= max then
    return s
  end
  return s:sub(1, max - 3) .. "..."
end

-- "2026-03-24T10:02:38Z" → "5m" / "3h" / "2d"
function M.relative_time(timestamp)
  if not timestamp then
    return ""
  end
  local y, mo, d, h, mi, s = timestamp:match("(%d+)-(%d+)-(%d+)T(%d+):(%d+):(%d+)")
  if not y then
    return ""
  end
  local ts = os.time({
    year = tonumber(y),
    month = tonumber(mo),
    day = tonumber(d),
    hour = tonumber(h),
    min = tonumber(mi),
    sec = tonumber(s),
  })
  local diff = os.time() - ts
  if diff < 3600 then
    return math.floor(diff / 60) .. "m"
  elseif diff < 86400 then
    return math.floor(diff / 3600) .. "h"
  end
  return math.floor(diff / 86400) .. "d"
end

return M
