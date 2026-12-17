-- mini.nvim (all modules)
-- UI chrome mirrors the modus mode-line / tab-bar / popup faces; signs mirror
-- diff-hl; icons mirror the modus accent hues.
return function(c, opts)
  return {
    -- statusline
    MiniStatuslineModeNormal = { fg = c.bg_main, bg = c.accent_0, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg_main, bg = c.prose_done, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg_main, bg = c.accent_1, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg_main, bg = c.err, bold = true },
    MiniStatuslineModeCommand = { fg = c.bg_main, bg = c.accent_2, bold = true },
    MiniStatuslineModeOther = { fg = c.bg_main, bg = c.fg_dim, bold = true },
    MiniStatuslineDevinfo = { fg = c.fg_alt, bg = c.bg_inactive },
    MiniStatuslineFileinfo = { fg = c.fg_alt, bg = c.bg_inactive },
    MiniStatuslineFilename = { fg = c.fg_main, bg = c.bg_mode_line_inactive },
    MiniStatuslineInactive = { fg = c.fg_dim, bg = c.bg_mode_line_inactive },

    -- tabline
    MiniTablineCurrent = { fg = c.fg_main, bg = c.bg_tab_current, bold = true },
    MiniTablineVisible = { fg = c.fg_main, bg = c.bg_tab_bar },
    MiniTablineHidden = { fg = c.fg_dim, bg = c.bg_tab_other },
    MiniTablineModifiedCurrent = { fg = c.warning, bg = c.bg_tab_current, bold = true },
    MiniTablineModifiedVisible = { fg = c.warning, bg = c.bg_tab_bar },
    MiniTablineModifiedHidden = { fg = c.warning, bg = c.bg_tab_other },
    MiniTablineFill = { bg = c.bg_tab_bar },
    MiniTablineTabpagesection = { fg = c.fg_main, bg = c.bg_active, bold = true },

    -- starter
    MiniStarterCurrent = {},
    MiniStarterFooter = { fg = c.fg_dim, italic = true },
    MiniStarterHeader = { fg = c.name, bold = true },
    MiniStarterInactive = { fg = c.comment },
    MiniStarterItem = { fg = c.fg_main },
    MiniStarterItemBullet = { fg = c.border },
    MiniStarterItemPrefix = { fg = c.warning },
    MiniStarterSection = { fg = c.accent_0 },
    MiniStarterQuery = { fg = c.info },

    -- files
    MiniFilesBorder = { fg = c.border, bg = c.bg_popup },
    MiniFilesBorderModified = { fg = c.warning, bg = c.bg_popup },
    MiniFilesCursorLine = { bg = c.bg_completion },
    MiniFilesDirectory = { fg = c.accent_0 },
    MiniFilesFile = { fg = c.fg_main },
    MiniFilesNormal = { fg = c.fg_main, bg = c.bg_popup },
    MiniFilesTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    MiniFilesTitleFocused = { fg = c.fg_main, bg = c.bg_popup, bold = true },

    -- pick
    MiniPickBorder = { fg = c.border, bg = c.bg_popup },
    MiniPickBorderBusy = { fg = c.warning, bg = c.bg_popup },
    MiniPickBorderText = { fg = c.fg_prompt, bg = c.bg_popup },
    MiniPickIconDirectory = { fg = c.accent_0 },
    MiniPickIconFile = { fg = c.fg_main },
    MiniPickHeader = { fg = c.fg_dim },
    MiniPickMatchCurrent = { bg = c.bg_completion },
    MiniPickMatchMarked = { bg = c.bg_mark_select },
    MiniPickMatchRanges = { fg = c.fg_search_static, bg = c.bg_search_static },
    MiniPickNormal = { fg = c.fg_main, bg = c.bg_popup },
    MiniPickPreviewLine = { bg = c.bg_hl_line },
    MiniPickPreviewRegion = { bg = c.bg_region },
    MiniPickPrompt = { fg = c.fg_prompt, bg = c.bg_popup },

    -- hipatterns
    MiniHipatternsFixme = { fg = c.bg_main, bg = c.err, bold = true },
    MiniHipatternsHack = { fg = c.bg_main, bg = c.warning, bold = true },
    MiniHipatternsNote = { fg = c.bg_main, bg = c.info, bold = true },
    MiniHipatternsTodo = { fg = c.bg_main, bg = c.prose_todo, bold = true },

    -- indentscope
    MiniIndentscopeSymbol = { fg = c.border },
    MiniIndentscopeSymbolOff = { fg = c.err },

    -- cursorword
    MiniCursorword = { underline = true, sp = c.border },
    MiniCursorwordCurrent = { underline = true },

    -- jump / jump2d
    MiniJump = { fg = c.fg_search_current, bg = c.bg_search_current, bold = true },
    MiniJump2dSpot = { fg = c.fg_search_current, bg = c.bg_search_current, bold = true },
    MiniJump2dSpotAhead = { fg = c.fg_dim, bg = c.bg_dim },
    MiniJump2dSpotUnique = { fg = c.fg_search_lazy, bg = c.bg_search_lazy, bold = true },
    MiniJump2dDim = { fg = c.fg_dim },

    -- diff
    MiniDiffSignAdd = { fg = c.fg_added_intense },
    MiniDiffSignChange = { fg = c.fg_changed_intense },
    MiniDiffSignDelete = { fg = c.fg_removed_intense },
    MiniDiffOverAdd = { bg = c.bg_added },
    MiniDiffOverChange = { bg = c.bg_changed },
    MiniDiffOverContext = { bg = c.bg_diff_context },
    MiniDiffOverDelete = { bg = c.bg_removed },

    -- deps
    MiniDepsChangeAdded = { fg = c.fg_added_intense },
    MiniDepsChangeRemoved = { fg = c.fg_removed_intense },
    MiniDepsHint = { fg = c.info },
    MiniDepsInfo = { fg = c.fg_main },
    MiniDepsMsgBreaking = { fg = c.warning },
    MiniDepsPlaceholder = { fg = c.fg_dim },
    MiniDepsTitle = { fg = c.name, bold = true },
    MiniDepsTitleError = { fg = c.err },
    MiniDepsTitleSame = { fg = c.fg_dim },
    MiniDepsTitleUpdate = { fg = c.info },

    -- map
    MiniMapNormal = { fg = c.fg_main, bg = c.bg_popup },
    MiniMapSymbolCount = { fg = c.fg_dim },
    MiniMapSymbolLine = { fg = c.fg_alt },
    MiniMapSymbolView = { fg = c.accent_0 },

    -- icons
    MiniIconsAzure = { fg = c.cyan },
    MiniIconsBlue = { fg = c.blue },
    MiniIconsCyan = { fg = c.cyan },
    MiniIconsGreen = { fg = c.green },
    MiniIconsGrey = { fg = c.fg_dim },
    MiniIconsOrange = { fg = c.rust },
    MiniIconsPurple = { fg = c.magenta },
    MiniIconsRed = { fg = c.red },
    MiniIconsYellow = { fg = c.yellow },

    -- clue
    MiniClueBorder = { fg = c.border, bg = c.bg_popup },
    MiniClueDescGroup = { fg = c.fg_dim },
    MiniClueDescSingle = { fg = c.fg_main },
    MiniClueNextKey = { fg = c.keyword },
    MiniClueNextKeyWithPostkeys = { fg = c.keyword },
    MiniClueSeparator = { fg = c.border },
    MiniClueTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },

    -- completion
    MiniCompletionActiveParameter = { fg = c.fg_active_argument, bg = c.bg_active_argument },

    -- test
    MiniTestEmphasis = { bold = true },
    MiniTestFail = { fg = c.err, bold = true },
    MiniTestPass = { fg = c.info, bold = true },

    -- notify
    MiniNotifyNormal = { fg = c.fg_main, bg = c.bg_popup },
    MiniNotifyBorder = { fg = c.border, bg = c.bg_popup },
    MiniNotifyTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },

    -- git
    MiniGitExampleTitle = { fg = c.fg_main, bold = true },
    MiniGitExampleTop = { fg = c.fg_added_intense },
    MiniGitExampleBot = { fg = c.fg_removed_intense },

    -- trailspace
    MiniTrailspace = { bg = c.bg_space_err },

    -- sessions
    MiniSessionsDirectory = { fg = c.accent_0 },
    MiniSessionsName = { fg = c.fg_main },
  }
end
