-- nvim --headless -u NONE -l tests/smoke.lua
local root = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":p:h:h")
vim.opt.rtp:prepend(root)
local variants = require("modus.palette").variants
local failed = 0
for _, v in ipairs(variants) do
  local ok, err = pcall(vim.cmd.colorscheme, "modus-" .. v:gsub("_", "-"))
  local n = 0
  if ok then
    for _ in pairs(vim.api.nvim_get_hl(0, {})) do n = n + 1 end
    local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
    if not normal.fg then ok, err = false, "Normal has no fg" end
  end
  if ok then
    print(("OK   %-24s %d groups"):format(v, n))
  else
    failed = failed + 1
    print(("FAIL %-24s %s"):format(v, err))
  end
end
os.exit(failed == 0 and 0 or 1)
