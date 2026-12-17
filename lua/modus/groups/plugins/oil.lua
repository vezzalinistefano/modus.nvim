-- oil.nvim
-- Directory names use accent-0; pending operations mirror the modus diff
-- foregrounds; cursorline mirrors `bg-completion'.
return function(c, opts)
  return {
    OilHidden = { fg = c.fg_dim },
    OilDir = { fg = c.accent_0 },
    OilDirIcon = { fg = c.accent_0 },
    OilSocket = { fg = c.accent_2 },
    OilFile = { fg = c.fg_main },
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
    OilLinkTarget = { fg = c.fg_dim },
    OilOrphanLink = { fg = c.warning },
    OilOrphanLinkTarget = { fg = c.fg_dim },
    OilPermission = { fg = c.fg_dim },
    OilPermissionRead = { fg = c.prose_done },
    OilPermissionWrite = { fg = c.warning },
    OilPermissionExecute = { fg = c.accent_1 },
    OilCursor = { fg = c.cursor, bg = c.fg_main },
    OilCursorLine = { bg = c.bg_completion },
    OilCursorLineNr = { fg = c.fg_line_number_active, bg = c.bg_completion },
    OilEntry = { fg = c.fg_main },
    OilColumn = { fg = c.fg_dim },
    OilColumnPadding = { fg = c.fg_dim },
    OilColumnSign = { fg = c.fg_dim },
    OilColumnIcon = { fg = c.fg_dim },
    OilColumnType = { fg = c.type },
    OilColumnMeta = { fg = c.fg_dim },
  }
end
