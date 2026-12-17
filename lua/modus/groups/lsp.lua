-- LSP UI groups plus the `@lsp.*` semantic-token highlight groups.
--
-- Emacs equivalents in modus-themes.el:
--   eglot-highlight-symbol-face -> LspReference{Text,Read,Write,Target}
--   eldoc-highlight-function-argument -> LspSignatureActiveParameter
--   lsp-details-face            -> LspInlayHint / LspCodeLens / LspCodeLensSeparator
--
-- Semantic tokens are linked onto the nvim-treesitter captures so that the
-- same Modus semantics (keyword, type, string, ...) apply everywhere.

return function(c, opts)
  local hl = {}

  -- References ------------------------------------------------------------
  -- eglot-highlight-symbol-face: :underline ,border
  hl.LspReferenceText = { underline = true, sp = c.border }
  hl.LspReferenceRead = { underline = true, sp = c.border }
  hl.LspReferenceWrite = { underline = true, sp = c.border }
  hl.LspReferenceTarget = { underline = true, sp = c.border }

  -- Signature help: eldoc-highlight-function-argument
  -- (:inherit modus-themes-bold :background bg-active-argument :foreground fg-active-argument)
  hl.LspSignatureActiveParameter = { fg = c.fg_active_argument, bg = c.bg_active_argument, bold = opts.bold_constructs }

  -- Inlay hints and code lens: lsp-details-face (:height 0.9 :foreground fg-dim)
  hl.LspInlayHint = { fg = c.fg_dim }
  hl.LspCodeLens = { fg = c.fg_dim }
  hl.LspCodeLensSeparator = { fg = c.fg_dim }

  -- Semantic token types -------------------------------------------------
  local type_links = {
    ["@lsp.type.namespace"] = "@module",
    ["@lsp.type.type"] = "@type",
    ["@lsp.type.class"] = "@type",
    ["@lsp.type.enum"] = "@type",
    ["@lsp.type.interface"] = "@type",
    ["@lsp.type.struct"] = "@type",
    ["@lsp.type.typeParameter"] = "@type",
    ["@lsp.type.parameter"] = "@variable.parameter",
    ["@lsp.type.variable"] = "@variable",
    ["@lsp.type.property"] = "@property",
    ["@lsp.type.enumMember"] = "@constant",
    ["@lsp.type.event"] = "@function",
    ["@lsp.type.function"] = "@function",
    ["@lsp.type.method"] = "@function.method",
    ["@lsp.type.macro"] = "@function.macro",
    ["@lsp.type.keyword"] = "@keyword",
    ["@lsp.type.modifier"] = "@keyword",
    ["@lsp.type.comment"] = "@comment",
    ["@lsp.type.string"] = "@string",
    ["@lsp.type.number"] = "@number",
    ["@lsp.type.regexp"] = "@string.regexp",
    ["@lsp.type.operator"] = "@operator",
    ["@lsp.type.decorator"] = "@attribute",
  }
  for name, target in pairs(type_links) do hl[name] = target end

  -- Semantic token modifiers ---------------------------------------------
  -- Modifiers are applied on top of the token type, so only give a colour to
  -- the ones that carry a distinct meaning; the rest stay no-ops.
  local mod_links = {
    ["@lsp.mod.deprecated"] = "DiagnosticDeprecated",
    ["@lsp.mod.readonly"] = "@constant",
    ["@lsp.mod.static"] = "@variable.member",
    ["@lsp.mod.documentation"] = "@comment.documentation",
    ["@lsp.mod.defaultLibrary"] = "@function.builtin",
    ["@lsp.mod.modification"] = "@variable",
    ["@lsp.mod.declaration"] = {},
    ["@lsp.mod.definition"] = {},
    ["@lsp.mod.abstract"] = {},
    ["@lsp.mod.async"] = {},
  }
  for name, target in pairs(mod_links) do hl[name] = target end

  return hl
end
