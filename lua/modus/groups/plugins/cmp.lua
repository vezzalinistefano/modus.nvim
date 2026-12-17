-- nvim-cmp
-- Popup -> modus `bg-popup' (company-tooltip), common matches -> the
-- modus-themes-completion-match-N colours.
return function(c, opts)
  local hl = {
    CmpDocumentation = { fg = c.fg_main, bg = c.bg_popup },
    CmpDocumentationBorder = { fg = c.border, bg = c.bg_popup },
    CmpItemAbbr = { fg = c.fg_main },
    CmpItemAbbrDeprecated = { fg = c.fg_dim, strikethrough = true },
    CmpItemAbbrMatch = { fg = c.fg_completion_match_0, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = c.fg_completion_match_1, bold = true },
    CmpItemKind = { fg = c.fg_alt },
    CmpItemMenu = { fg = c.fg_dim },
    CmpGhostText = { fg = c.fg_dim },
  }

  local kinds = {
    Class = c.type,
    Color = c.accent_1,
    Constant = c.constant,
    Constructor = c.type,
    Enum = c.type,
    EnumMember = c.constant,
    Event = c.accent_1,
    Field = c.property,
    File = c.accent_0,
    Folder = c.accent_0,
    Function = c.fnname,
    Interface = c.type,
    Keyword = c.keyword,
    Method = c.fnname,
    Module = c.type,
    Operator = c.operator,
    Property = c.property,
    Reference = c.accent_2,
    Snippet = c.accent_3,
    Struct = c.type,
    Text = c.fg_main,
    TypeParameter = c.type,
    Unit = c.constant,
    Value = c.constant,
    Variable = c.variable,
  }
  for kind, color in pairs(kinds) do
    hl["CmpItemKind" .. kind] = { fg = color }
  end
  return hl
end
