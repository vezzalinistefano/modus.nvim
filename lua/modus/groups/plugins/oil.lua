-- oil.nvim
-- Group names verified against stevearc/oil.nvim (lua/oil/**). Directory names
-- use accent-0; pending operations mirror the modus diff foregrounds.
return function(c, opts)
  return {
    Oil = { fg = c.fg_main, bg = c.bg_main },
    OilEmpty = { fg = c.fg_dim },
    OilEnter = { fg = c.fg_dim },
    OilHidden = { fg = c.fg_dim },
    OilDir = { fg = c.accent_0 },
    OilDirIcon = { fg = c.accent_0 },
    OilDirHidden = { fg = c.fg_dim },
    OilSocket = { fg = c.accent_2 },
    OilSocketHidden = { fg = c.fg_dim },
    OilFile = { fg = c.fg_main },
    OilFileHidden = { fg = c.fg_dim },
    OilCreate = { fg = c.fg_added_intense },
    OilDelete = { fg = c.fg_removed_intense },
    OilMove = { fg = c.fg_changed_intense },
    OilCopy = { fg = c.info },
    OilChange = { fg = c.warning },
    OilRestore = { fg = c.info },
    OilPurge = { fg = c.fg_dim },
    OilTrash = { fg = c.err },
    OilTrashSourcePath = { fg = c.fg_dim },
    OilLink = { fg = c.fg_link_symbolic },
    OilLinkHidden = { fg = c.fg_dim },
    OilLinkTarget = { fg = c.fg_dim },
    OilLinkTargetHidden = { fg = c.fg_dim },
    OilOrphanLink = { fg = c.warning },
    OilOrphanLinkHidden = { fg = c.fg_dim },
    OilOrphanLinkTarget = { fg = c.fg_dim },
    OilOrphanLinkTargetHidden = { fg = c.fg_dim },
    OilMutationComplete = { fg = c.info },
    OilPreviewCursor = { fg = c.cursor, bg = c.fg_main },
    OilVtext = { fg = c.fg_dim },
  }
end
