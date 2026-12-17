-- :Modus <variant>   load a variant (tab-completes)
-- :Modus toggle      switch between the configured light and dark variants
-- :Modus             show the current variant
if vim.g.loaded_modus then return end
vim.g.loaded_modus = true

vim.api.nvim_create_user_command("Modus", function(cmd)
  local modus, arg = require("modus"), cmd.args
  if arg == "" then
    vim.notify("modus: " .. (modus.variant or "not loaded"))
  elseif arg == "toggle" then
    local o = require("modus.config").options
    local is_dark = modus.variant and modus.variant:match("^vivendi")
    vim.cmd.colorscheme("modus-" .. (is_dark and o.light or o.dark):gsub("_", "-"))
  else
    local v = arg:gsub("^modus[-_]", ""):gsub("-", "_")
    if not vim.tbl_contains(require("modus.palette").variants, v) then
      return vim.notify("modus: unknown variant '" .. arg .. "'", vim.log.levels.ERROR)
    end
    vim.cmd.colorscheme("modus-" .. v:gsub("_", "-"))
  end
end, {
  nargs = "?",
  desc = "Switch Modus variant",
  complete = function(lead)
    local items = { "toggle" }
    for _, v in ipairs(require("modus.palette").variants) do items[#items + 1] = (v:gsub("_", "-")) end
    return vim.tbl_filter(function(i) return i:find(lead, 1, true) == 1 end, items)
  end,
})
