-- nvim-dap / nvim-dap-ui
-- Breakpoints/stops mirror the modus diagnostic foregrounds; UI chrome mirrors
-- the popup + prompt faces.
return function(c, opts)
  return {
    DapBreakpoint = { fg = c.err },
    DapBreakpointCondition = { fg = c.warning },
    DapBreakpointRejected = { fg = c.fg_dim },
    DapLogPoint = { fg = c.info },
    DapStopped = { fg = c.fg_added_intense },

    DapUIBreakpointsCurrentLine = { fg = c.fg_main, bold = true },
    DapUIBreakpointsDisabledLine = { fg = c.fg_dim },
    DapUIBreakpointsInfo = { fg = c.info },
    DapUIBreakpointsPath = { fg = c.accent_0 },
    DapUIBreakpointsLine = { fg = c.fg_main },
    DapUIBreakpointsFile = { fg = c.accent_0 },
    DapUIDecoration = { fg = c.border },
    DapUIFloatBorder = { fg = c.border },
    DapUILineNumber = { fg = c.fg_line_number_active },
    DapUIModifiedValue = { fg = c.warning, bold = true },
    DapUIPlayPause = { fg = c.prose_done },
    DapUIRestart = { fg = c.prose_done },
    DapUIScope = { fg = c.info },
    DapUISource = { fg = c.accent_1 },
    DapUIStepBack = { fg = c.accent_0 },
    DapUIStepInto = { fg = c.accent_0 },
    DapUIStepOut = { fg = c.accent_0 },
    DapUIStepOver = { fg = c.accent_0 },
    DapUIStop = { fg = c.err },
    DapUIUnavailable = { fg = c.fg_dim },
    DapUIWatchesEmpty = { fg = c.fg_dim },
    DapUIWatchesError = { fg = c.err },
    DapUIWatchesValue = { fg = c.prose_done },
    DapUIWinSelect = { fg = c.accent_1, bold = true },
    DapUIThread = { fg = c.info },
    DapUIStoppedThread = { fg = c.info },
    DapUIType = { fg = c.type },
    DapUIVariable = { fg = c.fg_main },
    DapUIValue = { fg = c.fg_main },
  }
end
