-- Turns a raw palette file ({ colors = {...}, mappings = {...} }) into one flat,
-- strict table: every Modus named colour and every semantic mapping resolved to hex.
local M = {}

M.variants = {
  "operandi", "operandi_tinted", "operandi_deuteranopia", "operandi_tritanopia",
  "vivendi", "vivendi_tinted", "vivendi_deuteranopia", "vivendi_tritanopia",
}

local function resolve(raw)
  local colors, mappings = raw.colors, raw.mappings or {}
  local out, visiting = {}, {}

  local function get(name)
    if out[name] then return out[name] end
    if name == "unspecified" or name == "NONE" then return "NONE" end
    if type(name) == "string" and name:match("^#%x%x%x%x%x%x$") then return name end
    if colors[name] then out[name] = colors[name]; return colors[name] end
    local ref = mappings[name]
    if ref == nil then error(("modus: unknown palette entry '%s'"):format(name), 0) end
    if visiting[name] then error(("modus: mapping cycle at '%s'"):format(name), 0) end
    visiting[name] = true
    local v = get(ref)
    visiting[name] = nil
    out[name] = v
    return v
  end

  for k in pairs(colors) do get(k) end
  for k in pairs(mappings) do get(k) end
  return out
end

-- Unknown keys raise instead of silently returning nil (catches typos in groups).
local function strict(t, variant)
  return setmetatable(t, {
    __index = function(_, k)
      error(("modus: palette '%s' has no key '%s'"):format(variant, tostring(k)), 2)
    end,
  })
end

function M.get(variant, opts)
  opts = opts or require("modus.config").options
  local ok, raw = pcall(require, "modus.palettes." .. variant)
  if not ok then error(("modus: unknown variant '%s'"):format(variant), 0) end
  local c = resolve(raw)
  c.none = "NONE"
  c.variant = variant
  c.is_dark = variant:match("^vivendi") ~= nil
  if opts.on_colors then opts.on_colors(c, variant) end
  return strict(c, variant)
end

return M
