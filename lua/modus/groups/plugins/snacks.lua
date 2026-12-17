-- snacks.nvim
-- Group names verified against folke/snacks.nvim (lua/snacks/**). Popups/pickers
-- reuse the modus completion + search + popup faces; the notifier mirrors the
-- Emacs warning/error/success faces. Levels are suffixed as
-- `SnacksNotifier<Kind><Level>` (see lua/snacks/notifier.lua:hl()).
return function(c, opts)
  local hl = {
    -- window chrome (lua/snacks/win.lua, prefix "Snacks")
    SnacksNormal = { fg = c.fg_main, bg = c.bg_popup },
    SnacksNormalNC = { fg = c.fg_main, bg = c.bg_popup },
    SnacksWinBar = { fg = c.fg_mode_line_active, bg = c.bg_mode_line_active, bold = true },
    SnacksWinBarNC = { fg = c.fg_mode_line_inactive, bg = c.bg_mode_line_inactive },
    SnacksWinSeparator = { fg = c.border },
    SnacksWinKey = { fg = c.keyword },
    SnacksWinKeySep = { fg = c.fg_dim },
    SnacksWinKeyDesc = { fg = c.fnname },
    SnacksFooter = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksFooterDesc = { fg = c.info },
    SnacksFooterKey = { fg = c.keybind },
    SnacksTitle = { fg = c.fg_main, bold = true },
    SnacksBackdrop = { bg = c.bg_dim },
    SnacksDim = { fg = c.fg_dim },

    -- indent (lua/snacks/indent.lua, prefix "SnacksIndent")
    SnacksIndent = { fg = c.border },
    SnacksIndentBlank = { fg = c.border },
    SnacksIndentScope = { fg = c.fg_dim },
    SnacksIndentChunk = { fg = c.bg_inactive },
    SnacksIndent1 = { fg = c.rainbow_1 },
    SnacksIndent2 = { fg = c.rainbow_2 },
    SnacksIndent3 = { fg = c.rainbow_3 },
    SnacksIndent4 = { fg = c.rainbow_4 },
    SnacksIndent5 = { fg = c.rainbow_5 },
    SnacksIndent6 = { fg = c.rainbow_6 },
    SnacksIndent7 = { fg = c.rainbow_7 },
    SnacksIndent8 = { fg = c.rainbow_8 },

    -- dashboard (lua/snacks/dashboard.lua, prefix "SnacksDashboard")
    SnacksDashboardNormal = { fg = c.fg_main, bg = c.bg_main },
    SnacksDashboardDesc = { fg = c.fg_dim },
    SnacksDashboardFile = { fg = c.accent_0 },
    SnacksDashboardDir = { fg = c.fg_dim },
    SnacksDashboardFooter = { fg = c.name },
    SnacksDashboardHeader = { fg = c.name },
    SnacksDashboardIcon = { fg = c.accent_1 },
    SnacksDashboardKey = { fg = c.keybind, bold = true },
    SnacksDashboardTerminal = { fg = c.fg_main },
    SnacksDashboardSpecial = { fg = c.accent_1 },
    SnacksDashboardTitle = { fg = c.name, bold = true },

    -- history / minimal notifier windows
    SnacksNotifierHistory = { fg = c.fg_main, bg = c.bg_popup },
    SnacksNotifierHistoryTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    SnacksNotifierHistoryDateTime = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksNotifierMinimal = { fg = c.fg_main, bg = c.bg_popup },

    -- input (lua/snacks/input.lua, prefix "SnacksInput")
    SnacksInputNormal = { fg = c.fg_main, bg = c.bg_popup },
    SnacksInputBorder = { fg = c.info, bg = c.bg_popup },
    SnacksInputTitle = { fg = c.info, bg = c.bg_popup, bold = true },
    SnacksInputIcon = { fg = c.info, bg = c.bg_popup },
    SnacksInputPrompt = { fg = c.info, bg = c.bg_popup },

    -- image (lua/snacks/image/init.lua, prefix "SnacksImage")
    SnacksImageSpinner = { fg = c.accent_1 },
    SnacksImageAnchor = { fg = c.accent_1 },
    SnacksImageLoading = { fg = c.fg_dim },
    SnacksImageMath = { fg = c.type },

    -- zen (lua/snacks/zen.lua, prefix "SnacksZen")
    SnacksZenIcon = { fg = c.warning },

    -- profiler (lua/snacks/profiler/ui.lua, prefix "SnacksProfiler")
    SnacksProfilerIcon = { fg = c.accent_1 },
    SnacksProfilerBadge = { fg = c.fg_main, bg = c.bg_active },
    SnacksProfilerIconInfo = { fg = c.info },
    SnacksProfilerIconWarn = { fg = c.warning },
    SnacksProfilerIconError = { fg = c.err },
    SnacksProfilerIconTrace = { fg = c.fg_dim },
    SnacksProfilerBadgeInfo = { fg = c.fg_prominent_note, bg = c.bg_prominent_note },
    SnacksProfilerBadgeWarn = { fg = c.fg_prominent_warning, bg = c.bg_prominent_warning },
    SnacksProfilerBadgeError = { fg = c.fg_prominent_err, bg = c.bg_prominent_err },
    SnacksProfilerBadgeTrace = { fg = c.fg_main, bg = c.bg_active },

    -- picker chrome (lua/snacks/picker/util/highlight.lua winhl)
    SnacksPicker = { fg = c.fg_main, bg = c.bg_popup },
    SnacksPickerBorder = { fg = c.border, bg = c.bg_popup },
    SnacksPickerTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    SnacksPickerFooter = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksPickerCursorLine = { bg = c.bg_completion },
    SnacksPickerList = { fg = c.fg_main, bg = c.bg_popup },
    SnacksPickerListBorder = { fg = c.border, bg = c.bg_popup },
    SnacksPickerListTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    SnacksPickerListFooter = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksPickerListCursorLine = { bg = c.bg_completion },
    SnacksPickerInput = { fg = c.fg_main, bg = c.bg_popup },
    SnacksPickerInputBorder = { fg = c.border, bg = c.bg_popup },
    SnacksPickerInputTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    SnacksPickerInputFooter = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksPickerInputCursorLine = { bg = c.bg_completion },
    SnacksPickerInputSearch = { fg = c.fg_search_static, bg = c.bg_search_static },
    SnacksPickerPreview = { fg = c.fg_main, bg = c.bg_popup },
    SnacksPickerPreviewBorder = { fg = c.border, bg = c.bg_popup },
    SnacksPickerPreviewTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    SnacksPickerPreviewFooter = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksPickerPreviewCursorLine = { bg = c.bg_hl_line },
    SnacksPickerBox = { fg = c.fg_main, bg = c.bg_popup },
    SnacksPickerBoxBorder = { fg = c.border, bg = c.bg_popup },
    SnacksPickerBoxTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true },
    SnacksPickerBoxFooter = { fg = c.fg_dim, bg = c.bg_popup },
    SnacksPickerBoxCursorLine = { bg = c.bg_completion },

    -- picker content (lua/snacks/picker/config/highlights.lua)
    SnacksPickerMatch = { fg = c.fg_search_static, bg = c.bg_search_static },
    SnacksPickerSearch = { fg = c.fg_search_static, bg = c.bg_search_static },
    SnacksPickerPrompt = { fg = c.fg_prompt },
    SnacksPickerSpecial = { fg = c.accent_1 },
    SnacksPickerLabel = { fg = c.accent_1 },
    SnacksPickerTotals = { fg = c.fg_dim },
    SnacksPickerFile = { fg = c.fg_main },
    SnacksPickerLink = { fg = c.fg_link_symbolic },
    SnacksPickerLinkBroken = { fg = c.err },
    SnacksPickerDirectory = { fg = c.accent_0 },
    SnacksPickerPathIgnored = { fg = c.fg_dim },
    SnacksPickerPathHidden = { fg = c.fg_dim },
    SnacksPickerDir = { fg = c.fg_dim },
    SnacksPickerToggle = { fg = c.info },
    SnacksPickerDimmed = { fg = c.fg_dim },
    SnacksPickerRow = { fg = c.string },
    SnacksPickerCol = { fg = c.fg_line_number_inactive },
    SnacksPickerComment = { fg = c.comment },
    SnacksPickerDesc = { fg = c.comment },
    SnacksPickerDelim = { fg = c.delimiter },
    SnacksPickerSpinner = { fg = c.accent_1 },
    SnacksPickerSelected = { fg = c.number },
    SnacksPickerCmd = { fg = c.fnname },
    SnacksPickerCmdBuiltin = { fg = c.builtin },
    SnacksPickerUnselected = { fg = c.fg_dim },
    SnacksPickerIdx = { fg = c.number },
    SnacksPickerBold = { bold = true },
    SnacksPickerTree = { fg = c.fg_line_number_inactive },
    SnacksPickerItalic = { italic = true },
    SnacksPickerCode = { fg = c.fg_prose_code, bg = c.bg_prose_block_contents },
    SnacksPickerKeymapLhs = { fg = c.keybind, bold = true },
    SnacksPickerKeymapRhs = { fg = c.fg_dim },
    SnacksPickerBufNr = { fg = c.number },
    SnacksPickerBufFlags = { fg = c.fg_dim },
    SnacksPickerBufType = { fg = c.fnname },
    SnacksPickerGitStatus = { fg = c.accent_1 },
    SnacksPickerGitStatusAdded = { fg = c.fg_added_intense },
    SnacksPickerGitStatusModified = { fg = c.warning },
    SnacksPickerGitStatusDeleted = { fg = c.fg_removed_intense },
    SnacksPickerGitStatusRenamed = { fg = c.accent_1 },
    SnacksPickerGitStatusUntracked = { fg = c.fg_dim },
    SnacksPickerGitBranch = { fg = c.name },
    SnacksPickerGitCommit = { fg = c.builtin },
    SnacksPickerGitMsg = { fg = c.builtin },
    SnacksPickerGitType = { fg = c.name },
    SnacksPickerGitDate = { fg = c.accent_1 },
    SnacksPickerIcon = { fg = c.accent_1 },
    SnacksPickerPickWin = { fg = c.fg_search_static, bg = c.bg_search_static },
    SnacksPickerPickWinCurrent = { fg = c.fg_search_current, bg = c.bg_search_current },
    SnacksPickerRule = { fg = c.punctuation },
  }

  -- notifier levels (lua/snacks/notifier.lua): SnacksNotifier<Kind><Level>
  local levels = {
    Info = c.info,
    Warn = c.warning,
    Error = c.err,
    Debug = c.fg_dim,
    Trace = c.fg_dim,
  }
  for level, color in pairs(levels) do
    hl["SnacksNotifier" .. level] = { fg = c.fg_main, bg = c.bg_popup }
    hl["SnacksNotifierTitle" .. level] = { fg = color, bg = c.bg_popup, bold = true }
    hl["SnacksNotifierIcon" .. level] = { fg = color, bg = c.bg_popup }
    hl["SnacksNotifierBorder" .. level] = { fg = color, bg = c.bg_popup }
    hl["SnacksNotifierFooter" .. level] = { fg = color, bg = c.bg_popup }
  end

  -- profiler heat-map shades (bg only, no fg)
  for i = 1, 8 do
    hl[("SnacksProfilerHot%02d"):format(i)] = { bg = c.bg_red_nuanced }
  end

  return hl
end
