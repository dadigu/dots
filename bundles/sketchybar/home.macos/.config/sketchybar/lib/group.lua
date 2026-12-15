-- Right-side group: one pill (bracket) behind its items, then a gap.
local theme = require("theme")

-- Item names from a (possibly nested) list of items; skips nil/true entries
-- from widgets that disabled themselves.
local function names_of(items, out)
  out = out or {}
  for _, item in pairs(items) do
    if type(item) == "table" then
      if item.name then
        out[#out + 1] = item.name
      else
        names_of(item, out)
      end
    end
  end
  return out
end

return function(name, items)
  local names = names_of(items)
  if #names == 0 then
    return
  end
  sbar.add("bracket", "group." .. name, names, { background = theme.pill() })
  sbar.add("item", "group." .. name .. ".gap", { position = "right", width = theme.style.gap })
end
