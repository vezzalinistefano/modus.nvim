-- WCAG contrast audit: nvim --headless -u NONE -l tests/contrast.lua [min_ratio]
-- Modus' promise: text >= 7:1 against its background. Every group with an fg is
-- checked against its own bg, or Normal's bg when it has none.
local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
vim.opt.rtp:prepend(root)
local MIN = tonumber(_G.arg and _G.arg[1]) or 7

local function lum(n)
  local function ch(x) x = x / 255; return x <= 0.03928 and x / 12.92 or ((x + 0.055) / 1.055) ^ 2.4 end
  return 0.2126 * ch(bit.rshift(n, 16)) + 0.7152 * ch(bit.band(bit.rshift(n, 8), 255)) + 0.0722 * ch(bit.band(n, 255))
end
local function ratio(a, b)
  local x, y = lum(a), lum(b)
  if x < y then x, y = y, x end
  return (x + 0.05) / (y + 0.05)
end

-- Groups that are deliberately low-contrast (decoration, not text) in upstream Modus too.
local exempt = {
  NonText = true, Whitespace = true, EndOfBuffer = true, WinSeparator = true, VertSplit = true,
  IblIndent = true, IblWhitespace = true, IblScope = true, LineNr = false,
}
local function is_exempt(name)
  if exempt[name] then return true end
  return name:match("Cursor") or name:match("EndOfBuffer")
    or name:match("Border$") or name:match("Separator") or name:match("Indent")
    or name:match("Scrollbar") or name:match("Thumb") or name:match("Unnecessary")
    or name:match("^LspInlayHint") or name:match("Shadow") or name:match("Conceal")
end

local total_fail = 0
for _, v in ipairs(require("modus.palette").variants) do
  vim.cmd.colorscheme("modus-" .. v:gsub("_", "-"))
  local normal_bg = vim.api.nvim_get_hl(0, { name = "Normal" }).bg
  local fails, checked = {}, 0
  local ours = require("modus.groups").get(require("modus").colors, require("modus.config").options)
  for name in pairs(ours) do
    local h = vim.api.nvim_get_hl(0, { name = name, link = false })
    if h.fg and not is_exempt(name) then
      local bg = h.bg or normal_bg
      if h.reverse then h.fg, bg = bg, h.fg end
      if h.fg == bg then goto continue end
      -- upstream's `border` colour is decoration (tree guides, progress, rules)
      if ("#%06x"):format(h.fg) == require("modus").colors.border:lower() then goto continue end -- fg==bg: deliberately hidden text
      checked = checked + 1
      local r = ratio(h.fg, bg)
      if r < MIN then fails[#fails + 1] = { name, r, h.fg, bg } end
    end
    ::continue::
  end
  table.sort(fails, function(a, b) return a[2] < b[2] end)
  total_fail = total_fail + #fails
  print(("%-24s checked=%d below %.1f:1 = %d"):format(v, checked, MIN, #fails))
  for i = 1, math.min(#fails, 12) do
    local f = fails[i]
    print(("    %-36s %.2f  fg=#%06x bg=#%06x"):format(f[1], f[2], f[3], f[4]))
  end
end
os.exit(total_fail == 0 and 0 or 1)
