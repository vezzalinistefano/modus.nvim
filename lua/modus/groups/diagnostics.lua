-- Diagnostic highlight groups (vim.diagnostic).
--
-- Emacs equivalents in modus-themes.el:
--   flymake-error / flycheck-error          -> Diagnostic{Error,UnderlineError}
--   flymake-warning / flycheck-warning      -> Diagnostic{...Warn...}
--   flymake-note / flycheck-info            -> Diagnostic{...Info,...Hint...}
--   flymake-*-echo-at-eol                   -> DiagnosticVirtualText* (slant + border underline)
--   flymake-*-fringe                        -> DiagnosticSign* (prominent bg/fg)
--   flymake-*-echo                          -> DiagnosticFloating*
--   eglot-diagnostic-tag-unnecessary-face   -> DiagnosticUnnecessary
--
-- Underlines use the dedicated underline-* palette colours with `undercurl',
-- exactly as upstream does (`:underline (:style wave :color ...)').

return function(c, opts)
  local hl = {}
  local italic = opts.italic_constructs

  -- Base groups (flymake-*-echo: foreground only) -------------------------
  hl.DiagnosticError = { fg = c.err }
  hl.DiagnosticWarn = { fg = c.warning }
  hl.DiagnosticInfo = { fg = c.info }
  hl.DiagnosticHint = { fg = c.info }
  hl.DiagnosticOk = { fg = c.info }

  -- Virtual text: flymake-*-echo-at-eol (slant + border underline) -------
  local function echo(fg)
    return { fg = fg, italic = italic, underline = true, sp = c.border }
  end
  hl.DiagnosticVirtualTextError = echo(c.err)
  hl.DiagnosticVirtualTextWarn = echo(c.warning)
  hl.DiagnosticVirtualTextInfo = echo(c.info)
  hl.DiagnosticVirtualTextHint = echo(c.info)
  hl.DiagnosticVirtualTextOk = echo(c.info)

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

  -- Signs: flymake-*-fringe / flycheck-fringe-* (prominent block) --------
  hl.DiagnosticSignError = { fg = c.fg_prominent_err, bg = c.bg_prominent_err }
  hl.DiagnosticSignWarn = { fg = c.fg_prominent_warning, bg = c.bg_prominent_warning }
  hl.DiagnosticSignInfo = { fg = c.fg_prominent_note, bg = c.bg_prominent_note }
  hl.DiagnosticSignHint = { fg = c.fg_prominent_note, bg = c.bg_prominent_note }
  hl.DiagnosticSignOk = { fg = c.fg_prominent_note, bg = c.bg_prominent_note }

  -- Floating windows: flymake-*-echo (foreground only; window bg is
  -- NormalFloat) ---------------------------------------------------------
  hl.DiagnosticFloatingError = { fg = c.err }
  hl.DiagnosticFloatingWarn = { fg = c.warning }
  hl.DiagnosticFloatingInfo = { fg = c.info }
  hl.DiagnosticFloatingHint = { fg = c.info }
  hl.DiagnosticFloatingOk = { fg = c.info }

  -- Deprecated / unnecessary ---------------------------------------------
  hl.DiagnosticDeprecated = { fg = c.fg_dim, strikethrough = true }
  hl.DiagnosticUnnecessary = { sp = c.underline_note, undercurl = true }

  return hl
end
