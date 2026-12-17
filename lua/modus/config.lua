local M = {}

---@class ModusConfig
M.defaults = {
  -- Light variant used when 'background' is light, dark variant when dark.
  light = "operandi", ---@type "operandi"|"operandi_tinted"|"operandi_deuteranopia"|"operandi_tritanopia"
  dark = "vivendi", ---@type "vivendi"|"vivendi_tinted"|"vivendi_deuteranopia"|"vivendi_tritanopia"
  transparent = false, -- don't paint the Normal background
  dim_inactive = false, -- use bg_dim for inactive windows
  terminal_colors = true, -- set vim.g.terminal_color_*
  styles = {
    comments = { italic = true },
    keywords = { bold = false },
    functions = {},
    variables = {},
    strings = {},
    types = {},
  },
  -- Modus' own toggles
  bold_constructs = false,
  italic_constructs = false,
  plugins = { all = true }, -- or { all = false, telescope = true, ... }
  ---@param colors table resolved palette (mutable)
  ---@param variant string
  on_colors = function(colors, variant) end,
  ---@param hl table<string, vim.api.keyset.highlight> (mutable)
  ---@param colors table
  on_highlights = function(hl, colors) end,
}

M.options = vim.deepcopy(M.defaults)

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

return M
