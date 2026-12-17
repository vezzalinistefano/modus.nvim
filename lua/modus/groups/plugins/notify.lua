-- nvim-notify
-- Body/border/title/icon per level, mirroring the modus error/warning/info
-- faces over the popup background.
return function(c, opts)
  return {
    NotifyBackground = { bg = c.bg_popup },
    NotifyDEBUGBody = { fg = c.fg_main, bg = c.bg_popup },
    NotifyDEBUGBorder = { fg = c.border, bg = c.bg_popup },
    NotifyDEBUGIcon = { fg = c.fg_dim },
    NotifyDEBUGTitle = { fg = c.fg_dim, bold = true },
    NotifyERRORBody = { fg = c.fg_main, bg = c.bg_popup },
    NotifyERRORBorder = { fg = c.err, bg = c.bg_popup },
    NotifyERRORIcon = { fg = c.err },
    NotifyERRORTitle = { fg = c.err, bold = true },
    NotifyINFOBody = { fg = c.fg_main, bg = c.bg_popup },
    NotifyINFOBorder = { fg = c.info, bg = c.bg_popup },
    NotifyINFOIcon = { fg = c.info },
    NotifyINFOTitle = { fg = c.info, bold = true },
    NotifyTRACEBody = { fg = c.fg_main, bg = c.bg_popup },
    NotifyTRACEBorder = { fg = c.border, bg = c.bg_popup },
    NotifyTRACEIcon = { fg = c.fg_dim },
    NotifyTRACETitle = { fg = c.fg_dim, bold = true },
    NotifyWARNBody = { fg = c.fg_main, bg = c.bg_popup },
    NotifyWARNBorder = { fg = c.warning, bg = c.bg_popup },
    NotifyWARNIcon = { fg = c.warning },
    NotifyWARNTitle = { fg = c.warning, bold = true },
  }
end
