-- tools/gen_palettes.lua
--
-- Deterministic generator for lua/modus/palettes/<variant>.lua.
--
-- It parses the upstream palette definitions out of
-- .upstream/modus-themes.el (GPL-3.0, https://github.com/protesilaos/modus-themes).
-- Each variant is defined upstream as:
--
--   (defconst modus-themes-<variant>-palette
--     (append
--      '( ...variant entries... )
--      modus-themes-common-palette-mappings))
--
-- so the resolved palette is the variant's own entries followed by the shared
-- `modus-themes-common-palette-mappings` entries, with the variant winning on
-- name collisions.
--
-- Every (name "#hex") entry becomes a `colors` key and every (name symbol)
-- entry becomes a `mappings` key.  Emacs `-` is rewritten to `_` in names and
-- in symbol values.  Keys are emitted sorted.
--
-- Run with:
--   nvim --headless -u NONE -l tools/gen_palettes.lua

local script = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p")
local root = vim.fn.fnamemodify(script, ":h:h")
local upstream = root .. "/.upstream/modus-themes.el"
local outdir = root .. "/lua/modus/palettes"

local variants = {
  { file = "operandi", sym = "operandi" },
  { file = "operandi_tinted", sym = "operandi-tinted" },
  { file = "operandi_deuteranopia", sym = "operandi-deuteranopia" },
  { file = "operandi_tritanopia", sym = "operandi-tritanopia" },
  { file = "vivendi", sym = "vivendi" },
  { file = "vivendi_tinted", sym = "vivendi-tinted" },
  { file = "vivendi_deuteranopia", sym = "vivendi-deuteranopia" },
  { file = "vivendi_tritanopia", sym = "vivendi-tritanopia" },
}

local function read_lines(path)
  local fh = assert(io.open(path, "r"))
  local lines = {}
  for line in fh:lines() do lines[#lines + 1] = line end
  fh:close()
  return lines
end

-- Drop Emacs comments (`;` to end of line).  The palette corpus contains no
-- `;` inside strings, so this is safe for the regions we read.
local function strip_comment(line)
  return (line:gsub(";.*$", ""))
end

-- Return the 1-based line index whose trimmed text equals `prefix` (or starts
-- with it when longer definitions wrap).  Matching on the full defconst head
-- keeps `operandi` from matching `operandi-tinted` and so on.
local function find_defconst(lines, sym)
  local head = "(defconst modus-themes-" .. sym .. "-palette"
  for i, line in ipairs(lines) do
    local trimmed = line:gsub("^%s+", "")
    if trimmed:sub(1, #head) == head then return i end
  end
  error("could not find " .. head)
end

-- Extract two-element (name value) forms from a chunk of palette text.
local function entries(text)
  local out = {}
  for name, value in text:gmatch("%(([%w%-]+)%s+([^%s()]+)%)") do
    out[#out + 1] = { name = name, value = value }
  end
  return out
end

local function region_text(lines, from, to)
  local buf = {}
  for i = from, to do buf[#buf + 1] = strip_comment(lines[i]) end
  return table.concat(buf, "\n")
end

local lines = read_lines(upstream)

-- Shared mappings live in their own defconst; stop just before the first
-- variant palette definition.
local common_head = "(defconst modus-themes-common-palette-mappings"
local common_start = nil
for i, line in ipairs(lines) do
  if line:sub(1, #common_head) == common_head then common_start = i; break end
end
assert(common_start, "common palette mappings not found")

local operandi_start = find_defconst(lines, "operandi")
local common = entries(region_text(lines, common_start, operandi_start - 1))

local function norm(s) return (s:gsub("-", "_")) end

local report = {}
for _, v in ipairs(variants) do
  local start = find_defconst(lines, v.sym)
  -- The variant block ends at the line pulling in the shared mappings.
  local stop = start
  for i = start, #lines do
    if lines[i]:find("modus-themes-common-palette-mappings)", 1, true) then
      stop = i
      break
    end
  end
  local own = entries(region_text(lines, start, stop))

  local colors, mappings, seen = {}, {}, {}
  local function add(name, value)
    name = norm(name)
    if seen[name] then return end
    seen[name] = true
    if value:sub(1, 1) == '"' then
      colors[name] = value
    else
      mappings[name] = norm(value)
    end
  end

  -- Variant entries first: they take precedence over the shared mappings.
  for _, e in ipairs(own) do add(e.name, e.value) end
  for _, e in ipairs(common) do add(e.name, e.value) end

  local ckeys = {}
  for k in pairs(colors) do ckeys[#ckeys + 1] = k end
  local mkeys = {}
  for k in pairs(mappings) do mkeys[#mkeys + 1] = k end
  table.sort(ckeys)
  table.sort(mkeys)

  local out = {}
  out[#out + 1] = "-- Generated from modus-themes (GPL-3.0) by tools/gen_palettes.lua."
  out[#out + 1] = "-- Upstream: https://github.com/protesilaos/modus-themes"
  out[#out + 1] = "-- Do not edit by hand; regenerate with:"
  out[#out + 1] = "--   nvim --headless -u NONE -l tools/gen_palettes.lua"
  out[#out + 1] = "return {"
  out[#out + 1] = "  colors = {"
  for _, k in ipairs(ckeys) do
    out[#out + 1] = ("    %s = %s,"):format(k, colors[k])
  end
  out[#out + 1] = "  },"
  out[#out + 1] = "  mappings = {"
  for _, k in ipairs(mkeys) do
    out[#out + 1] = ('    %s = "%s",'):format(k, mappings[k])
  end
  out[#out + 1] = "  },"
  out[#out + 1] = "}"
  out[#out + 1] = ""

  vim.fn.mkdir(outdir, "p")
  local dest = outdir .. "/" .. v.file .. ".lua"
  local fh = assert(io.open(dest, "w"))
  fh:write(table.concat(out, "\n"))
  fh:close()

  report[#report + 1] = {
    file = v.file,
    colors = #ckeys,
    mappings = #mkeys,
  }
end

for _, r in ipairs(report) do
  print(("%-24s colors=%3d mappings=%3d"):format(r.file, r.colors, r.mappings))
end
