local M = {}

-- Core modules always load. Each returns function(c, opts) -> { Group = spec }.
M.core = { "editor", "syntax", "diagnostics", "lsp", "treesitter" }

-- Plugin modules: key = opts.plugins key, value = module under groups/plugins/.
M.plugins = {
  telescope = "telescope",
  fzf = "fzf",
  snacks = "snacks",
  gitsigns = "gitsigns",
  cmp = "cmp",
  blink = "blink",
  which_key = "which_key",
  mini = "mini",
  neo_tree = "neo_tree",
  nvim_tree = "nvim_tree",
  oil = "oil",
  lazy = "lazy",
  noice = "noice",
  notify = "notify",
  indent_blankline = "indent_blankline",
  flash = "flash",
  trouble = "trouble",
  dap = "dap",
  render_markdown = "render_markdown",
  rainbow_delimiters = "rainbow_delimiters",
  neogit = "neogit",
  diffview = "diffview",
}

local function try(modname, c, opts, out)
  local ok, mod = pcall(require, modname)
  if not ok then
    if not tostring(mod):find("module '" .. modname .. "' not found", 1, true) then error(mod, 0) end
    return
  end
  for name, spec in pairs(mod(c, opts)) do out[name] = spec end
end

function M.get(c, opts)
  local hl = {}
  for _, name in ipairs(M.core) do try("modus.groups." .. name, c, opts, hl) end
  local p = opts.plugins or {}
  for key, mod in pairs(M.plugins) do
    local enabled = p[key]
    if enabled == nil then enabled = p.all ~= false end
    if enabled then try("modus.groups.plugins." .. mod, c, opts, hl) end
  end
  return hl
end

return M
