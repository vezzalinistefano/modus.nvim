-- trouble.nvim (v3)
-- List text mirrors font-lock; counts use `identifier'; preview uses
-- `bg-hl-line'; matches use the modus search-static face.
return function(c, opts)
  return {
    TroubleNormal = { fg = c.fg_main, bg = c.bg_popup },
    TroubleNormalNC = { fg = c.fg_main, bg = c.bg_popup },
    TroubleText = { fg = c.fg_main },
    TroubleCount = { fg = c.identifier },
    TroubleFile = { fg = c.accent_0 },
    TroubleDirectory = { fg = c.accent_0 },
    TroubleSource = { fg = c.fg_dim },
    TroubleCode = { fg = c.fg_alt },
    TroublePos = { fg = c.fg_dim },
    TroubleIndent = { fg = c.border },
    TroubleFoldIcon = { fg = c.fg_dim },
    TroubleIcon = { fg = c.fg_dim },
    TroublePreview = { bg = c.bg_hl_line },
    TroubleTextHl = { fg = c.fg_search_static, bg = c.bg_search_static },
  }
end
