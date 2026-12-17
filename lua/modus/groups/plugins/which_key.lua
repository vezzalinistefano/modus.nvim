-- which-key.nvim
-- Keys mirror the Emacs `help-key-binding' face (keybind), groups mirror
-- font-lock-keyword, float chrome mirrors the modus popup.
return function(c, opts)
  return {
    WhichKey = { fg = c.fg_main },
    WhichKeyGroup = { fg = c.keyword },
    WhichKeyDesc = { fg = c.fg_main },
    WhichKeySeparator = { fg = c.fg_dim },
    WhichKeyFloat = { bg = c.bg_popup },
    WhichKeyBorder = { fg = c.border, bg = c.bg_popup },
    WhichKeyValue = { fg = c.fg_dim },
    WhichKeyTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    WhichKeyNormal = { fg = c.fg_main, bg = c.bg_popup },
    WhichKeyIcon = { fg = c.fg_main },
    WhichKeyIconAzure = { fg = c.cyan },
    WhichKeyIconBlue = { fg = c.blue },
    WhichKeyIconCyan = { fg = c.cyan },
    WhichKeyIconGreen = { fg = c.green },
    WhichKeyIconGrey = { fg = c.fg_dim },
    WhichKeyIconOrange = { fg = c.rust },
    WhichKeyIconPurple = { fg = c.magenta },
    WhichKeyIconRed = { fg = c.red },
    WhichKeyIconYellow = { fg = c.yellow },
  }
end
