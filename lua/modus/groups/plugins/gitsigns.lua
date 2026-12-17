-- gitsigns.nvim
-- Signs mirror diff-hl-{insert,delete,change}; line backgrounds mirror the
-- diff-mode added/removed/changed faces.
return function(c, opts)
  return {
    GitSignsAdd = { fg = c.fg_added_intense },
    GitSignsChange = { fg = c.fg_changed_intense },
    GitSignsDelete = { fg = c.fg_removed_intense },
    GitSignsTopdelete = { fg = c.fg_removed_intense },
    GitSignsChangedelete = { fg = c.fg_changed_intense },
    GitSignsUntracked = { fg = c.fg_dim },

    GitSignsAddNr = { fg = c.fg_added_intense },
    GitSignsChangeNr = { fg = c.fg_changed_intense },
    GitSignsDeleteNr = { fg = c.fg_removed_intense },
    GitSignsTopdeleteNr = { fg = c.fg_removed_intense },
    GitSignsChangedeleteNr = { fg = c.fg_changed_intense },
    GitSignsUntrackedNr = { fg = c.fg_dim },

    GitSignsAddLn = { bg = c.bg_added },
    GitSignsChangeLn = { bg = c.bg_changed },
    GitSignsDeleteLn = { bg = c.bg_removed },
    GitSignsTopdeleteLn = { bg = c.bg_removed },
    GitSignsChangedeleteLn = { bg = c.bg_changed },
    GitSignsUntrackedLn = { bg = c.bg_dim },

    GitSignsAddCul = { bg = c.bg_added_faint },
    GitSignsChangeCul = { bg = c.bg_changed_faint },
    GitSignsDeleteCul = { bg = c.bg_removed_faint },
    GitSignsTopdeleteCul = { bg = c.bg_removed_faint },
    GitSignsChangedeleteCul = { bg = c.bg_changed_faint },
    GitSignsUntrackedCul = { bg = c.bg_dim },

    GitSignsAddInline = { bg = c.bg_added_refine },
    GitSignsChangeInline = { bg = c.bg_changed_refine },
    GitSignsDeleteInline = { bg = c.bg_removed_refine },
    GitSignsAddLnInline = { bg = c.bg_added_refine },
    GitSignsChangeLnInline = { bg = c.bg_changed_refine },
    GitSignsDeleteLnInline = { bg = c.bg_removed_refine },

    GitSignsAddPreview = { bg = c.bg_added_faint, fg = c.fg_added },
    GitSignsDeletePreview = { bg = c.bg_removed_faint, fg = c.fg_removed },
    GitSignsDeleteVirtLn = { bg = c.bg_removed_faint },
    GitSignsDeleteVirtLnInline = { bg = c.bg_removed_refine },
    GitSignsVirtLnum = { bg = c.bg_dim, fg = c.fg_dim },
    GitSignsCurrentLineBlame = { fg = c.fg_dim },
  }
end
