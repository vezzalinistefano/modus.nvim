-- trouble.nvim (v3)
-- List text mirrors font-lock; counts use `identifier'; preview uses
-- `bg-hl-line'; matches use the modus search-static face.
return function(c, opts)
  return {
    Trouble = { fg = c.fg_main, bg = c.bg_popup },
    TroubleNormal = { fg = c.fg_main, bg = c.bg_popup },
    TroubleNormalNC = { fg = c.fg_main, bg = c.bg_popup },
    TroubleText = { fg = c.fg_main },
    TroubleCount = { fg = c.identifier },
    TroubleFilename = { fg = c.accent_0 },
    TroubleDirectory = { fg = c.accent_0 },
    TroubleSource = { fg = c.fg_dim },
    TroubleCode = { fg = c.fg_alt },
    TroublePos = { fg = c.fg_dim },
    TroubleIndent = { fg = c.border },
    TroubleIcon = { fg = c.fg_dim },
    TroubleIconDirectory = { fg = c.accent_0 },
    TroubleStatusline = { fg = c.fg_mode_line_active, bg = c.bg_mode_line_active },
    TroublePreview = { bg = c.bg_hl_line },
  }
end
