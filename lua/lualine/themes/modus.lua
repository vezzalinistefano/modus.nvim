-- lualine theme for modus.nvim.
--
-- Colours are read from the loaded modus palette (`require("modus").colors`)
-- when available, otherwise resolved from the palette file matching
-- 'background'.  Section `a` uses the modus prominent mode colours
-- (bg-*-intense with fg-main); sections `b`/`c` use the active mode-line
-- semantics; inactive windows use the inactive mode-line pair.
--
-- Usage:
--   require("lualine").setup({ options = { theme = "modus" } })
local M = {}

local function palette()
  local ok, modus = pcall(require, "modus")
  if ok and type(modus.colors) == "table" then
    return modus.colors
  end
  local opts = require("modus.config").options
  local variant = vim.o.background == "light" and opts.light or opts.dark
  return require("modus.palette").get(variant, opts)
end

local c = palette()

local function sections(bg)
  return {
    a = { fg = c.fg_main, bg = bg, gui = "bold" },
    b = { fg = c.fg_mode_line_active, bg = c.bg_mode_line_active },
    c = { fg = c.fg_mode_line_active, bg = c.bg_mode_line_active },
  }
end

M.normal = sections(c.bg_blue_intense)
M.insert = sections(c.bg_green_intense)
M.visual = sections(c.bg_magenta_intense)
M.replace = sections(c.bg_red_intense)
M.command = sections(c.bg_yellow_intense)
M.terminal = sections(c.bg_cyan_intense)

M.inactive = {
  a = { fg = c.fg_mode_line_inactive, bg = c.bg_mode_line_inactive },
  b = { fg = c.fg_mode_line_inactive, bg = c.bg_mode_line_inactive },
  c = { fg = c.fg_mode_line_inactive, bg = c.bg_mode_line_inactive },
}

return M
