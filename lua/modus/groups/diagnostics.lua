-- Diagnostic highlight groups (vim.diagnostic).
--
-- Emacs equivalents in modus-themes.el:
--   flymake-error / flycheck-error          -> Diagnostic{Error,UnderlineError,VirtualTextError}
--   flymake-warning / flycheck-warning      -> Diagnostic{...Warn...}
--   flymake-note / flycheck-info            -> Diagnostic{...Info,...Hint...}
--   flymake-*-fringe                        -> Diagnostic{Sign,...}Error/Warn/Info
--   eglot-diagnostic-tag-unnecessary-face   -> DiagnosticUnnecessary
--
-- Underlines use the dedicated underline-* palette colours with `undercurl',
-- exactly as upstream does (`:underline (:style wave :color ...)').

return function(c, opts)
  local hl = {}

  -- Base groups ----------------------------------------------------------
  hl.DiagnosticError = { fg = c.err }
  hl.DiagnosticWarn = { fg = c.warning }
  hl.DiagnosticInfo = { fg = c.info }
  hl.DiagnosticHint = { fg = c.info }
  hl.DiagnosticOk = { fg = c.info }

  -- Virtual text ---------------------------------------------------------
  hl.DiagnosticVirtualTextError = { fg = c.err }
  hl.DiagnosticVirtualTextWarn = { fg = c.warning }
  hl.DiagnosticVirtualTextInfo = { fg = c.info }
  hl.DiagnosticVirtualTextHint = { fg = c.info }
  hl.DiagnosticVirtualTextOk = { fg = c.info }

  -- Virtual lines --------------------------------------------------------
  hl.DiagnosticVirtualLinesError = { fg = c.err }
  hl.DiagnosticVirtualLinesWarn = { fg = c.warning }
  hl.DiagnosticVirtualLinesInfo = { fg = c.info }
  hl.DiagnosticVirtualLinesHint = { fg = c.info }
  hl.DiagnosticVirtualLinesOk = { fg = c.info }

  -- Underlines (undercurl with the matching sp colour) -------------------
  hl.DiagnosticUnderlineError = { sp = c.underline_err, undercurl = true }
  hl.DiagnosticUnderlineWarn = { sp = c.underline_warning, undercurl = true }
  hl.DiagnosticUnderlineInfo = { sp = c.underline_note, undercurl = true }
  hl.DiagnosticUnderlineHint = { sp = c.underline_note, undercurl = true }
  hl.DiagnosticUnderlineOk = { sp = c.underline_note, undercurl = true }

  -- Signs ----------------------------------------------------------------
  hl.DiagnosticSignError = { fg = c.err }
  hl.DiagnosticSignWarn = { fg = c.warning }
  hl.DiagnosticSignInfo = { fg = c.info }
  hl.DiagnosticSignHint = { fg = c.info }
  hl.DiagnosticSignOk = { fg = c.info }

  -- Floating windows -----------------------------------------------------
  hl.DiagnosticFloatingError = { fg = c.err, bg = c.bg_popup }
  hl.DiagnosticFloatingWarn = { fg = c.warning, bg = c.bg_popup }
  hl.DiagnosticFloatingInfo = { fg = c.info, bg = c.bg_popup }
  hl.DiagnosticFloatingHint = { fg = c.info, bg = c.bg_popup }
  hl.DiagnosticFloatingOk = { fg = c.info, bg = c.bg_popup }

  -- Deprecated / unnecessary ---------------------------------------------
  hl.DiagnosticDeprecated = { fg = c.fg_dim, strikethrough = true }
  hl.DiagnosticUnnecessary = { fg = c.fg_dim, sp = c.underline_note, undercurl = true }

  return hl
end
