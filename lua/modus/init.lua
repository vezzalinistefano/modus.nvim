local M = {}

M.setup = function(opts) require("modus.config").setup(opts) end

---@param variant? string e.g. "vivendi_tinted"; defaults from 'background'
function M.load(variant)
  local opts = require("modus.config").options
  if not variant then
    variant = vim.o.background == "light" and opts.light or opts.dark
  end
  -- Keep 'background' consistent with the variant before clearing.
  local bg = variant:match("^vivendi") and "dark" or "light"
  if vim.o.background ~= bg then vim.o.background = bg end

  if vim.g.colors_name then vim.cmd("hi clear") end
  vim.o.termguicolors = true

  local c = require("modus.palette").get(variant, opts)
  local hl = require("modus.groups").get(c, opts)
  opts.on_highlights(hl, c)

  for name, spec in pairs(hl) do
    if type(spec) == "string" then spec = { link = spec } end
    vim.api.nvim_set_hl(0, name, spec)
  end

  if opts.terminal_colors then
    local ok, term = pcall(require, "modus.terminal")
    if ok then term.apply(c) end
  end

  vim.g.colors_name = variant == "operandi" and "modus-operandi"
    or ("modus-" .. variant:gsub("_", "-"))
  M.variant = variant
  M.colors = c
end

return M
