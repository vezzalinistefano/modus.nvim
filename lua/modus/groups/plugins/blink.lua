-- blink.cmp
-- Menu -> modus `bg-popup', selection -> `bg-completion', matches -> the
-- modus-themes-completion-match-N colours.
return function(c, opts)
  local hl = {
    BlinkCmpMenu = { fg = c.fg_main, bg = c.bg_popup },
    BlinkCmpMenuBorder = { fg = c.border, bg = c.bg_popup },
    BlinkCmpMenuSelection = { fg = c.fg_main, bg = c.bg_completion },
    BlinkCmpScrollBarThumb = { bg = c.fg_alt },
    BlinkCmpScrollBarGutter = { bg = c.bg_inactive },
    BlinkCmpLabel = { fg = c.fg_main },
    BlinkCmpLabelDeprecated = { fg = c.fg_dim, strikethrough = true },
    BlinkCmpLabelMatch = { fg = c.fg_completion_match_0, bold = true },
    BlinkCmpLabelDetail = { fg = c.fg_dim },
    BlinkCmpLabelDescription = { fg = c.fg_dim },
    BlinkCmpKind = { fg = c.fg_alt },
    BlinkCmpSource = { fg = c.fg_dim },
    BlinkCmpGhostText = { fg = c.fg_dim },
    BlinkCmpDoc = { fg = c.fg_main, bg = c.bg_popup },
    BlinkCmpDocBorder = { fg = c.border, bg = c.bg_popup },
    BlinkCmpDocSeparator = { fg = c.border, bg = c.bg_popup },
    BlinkCmpDocCursorLine = { bg = c.bg_hl_line },
    BlinkCmpSignatureHelp = { fg = c.fg_main, bg = c.bg_popup },
    BlinkCmpSignatureHelpBorder = { fg = c.border, bg = c.bg_popup },
    BlinkCmpSignatureHelpActiveParameter = { fg = c.fg_active_argument, bg = c.bg_active_argument },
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
    hl["BlinkCmpKind" .. kind] = { fg = color }
  end
  return hl
end
