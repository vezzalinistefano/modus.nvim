-- Built-in UI highlight groups.
--
-- Ported from the upstream faces in modus-themes.el, using the semantic
-- palette mappings so that every variant (tinted / deuteranopia / tritanopia)
-- follows automatically.  Emacs face   ->  Neovim group:
--   default          -> Normal          region          -> Visual
--   cursor           -> Cursor          hl-line         -> CursorLine
--   line-number      -> LineNr          line-number-current-line -> CursorLineNr
--   fringe           -> SignColumn      fill-column-indicator    -> ColorColumn
--   lazy-highlight   -> Search          isearch         -> IncSearch/CurSearch
--   query-replace    -> Substitute      show-paren-match -> MatchParen
--   mode-line        -> StatusLine      mode-line-inactive -> StatusLineNC
--   tab-line         -> TabLine         vertical-border -> WinSeparator
--   diff-*           -> Diff*           flyspell-*      -> Spell*
--   tooltip          -> NormalFloat     error/warning/success -> ErrorMsg/WarningMsg/MoreMsg

-- WCAG relative luminance / contrast ratio for hex colours (used to pick a
-- readable colour where a single upstream colour cannot cover all variants).
local function luminance(hex)
  local function lin(x) return x <= 0.03928 and x / 12.92 or ((x + 0.055) / 1.055) ^ 2.4 end
  return 0.2126 * lin(tonumber(hex:sub(2, 3), 16) / 255)
    + 0.7152 * lin(tonumber(hex:sub(4, 5), 16) / 255)
    + 0.0722 * lin(tonumber(hex:sub(6, 7), 16) / 255)
end

local function contrast_ratio(a, b)
  local x, y = luminance(a), luminance(b)
  if x < y then x, y = y, x end
  return (x + 0.05) / (y + 0.05)
end

return function(c, opts)
  local hl = {}
  local italic = opts.italic_constructs
  local bold = opts.bold_constructs
  local transparent = opts.transparent
  local bg_main = transparent and c.none or c.bg_main
  local sign_bg = transparent and c.none or c.fringe

  -- Essentials -----------------------------------------------------------
  hl.Normal = { fg = c.fg_main, bg = bg_main }
  hl.NormalNC = { fg = c.fg_main, bg = opts.dim_inactive and c.bg_dim or bg_main }
  hl.NormalFloat = { fg = c.fg_main, bg = c.bg_popup }
  hl.FloatBorder = { fg = c.border, bg = c.bg_popup }
  hl.FloatTitle = { fg = c.fg_main, bg = c.bg_popup, bold = true }
  hl.FloatFooter = { fg = c.fg_main, bg = c.bg_popup, bold = true }
  hl.FloatShadow = { bg = c.bg_dim }
  hl.FloatShadowThrough = { bg = c.bg_dim }
  hl.WinBar = { fg = c.fg_main, bg = c.bg_dim }          -- header-line (no bold)
  hl.WinBarNC = { fg = c.fg_dim, bg = c.bg_dim }         -- header-line-inactive
  hl.MsgArea = { fg = c.fg_main, bg = bg_main }
  hl.MsgSeparator = { fg = c.border, bg = c.border }     -- separator-line

  -- Cursor ---------------------------------------------------------------
  hl.Cursor = { fg = c.bg_main, bg = c.cursor }
  hl.lCursor = { link = "Cursor" }
  hl.CursorIM = { link = "Cursor" }
  hl.TermCursor = { link = "Cursor" }
  hl.TermCursorNC = { fg = c.bg_main, bg = c.bg_active }
  hl.CursorColumn = { bg = c.bg_hl_line }
  hl.CursorLine = { bg = c.bg_hl_line }

  -- Line numbers, signs, margins -----------------------------------------
  hl.LineNr = { fg = c.fg_line_number_inactive, bg = c.bg_line_number_inactive }
  hl.LineNrAbove = { link = "LineNr" }
  hl.LineNrBelow = { link = "LineNr" }
  hl.CursorLineNr = { fg = c.fg_line_number_active, bg = c.bg_line_number_active, bold = true }
  hl.CursorLineSign = { bg = c.bg_line_number_active }
  hl.CursorLineFold = { bg = c.bg_line_number_active }
  hl.SignColumn = { fg = c.fg_main, bg = sign_bg }
  hl.FoldColumn = { fg = c.fg_dim, bg = sign_bg }
  hl.ColorColumn = { bg = c.bg_active }

  -- Concealed / non-text characters --------------------------------------
  hl.Conceal = { fg = c.fg_dim }
  hl.NonText = { fg = c.fg_dim }
  hl.EndOfBuffer = { fg = c.fg_dim }
  hl.SpecialKey = { fg = c.keybind, bold = bold }
  hl.Whitespace = { fg = c.fg_space }

  -- Directories, titles, prompts and messages ----------------------------
  hl.Directory = { fg = c.accent_0 }
  hl.Title = { fg = c.fg_heading_1, bold = true }
  hl.Question = { fg = c.fg_prompt, bold = bold }        -- minibuffer-prompt
  hl.ModeMsg = { fg = c.fg_main, bold = true }
  hl.MoreMsg = { fg = c.info, bold = bold }              -- success
  hl.OkMsg = { fg = c.info, bold = bold }                -- success
  hl.ErrorMsg = { fg = c.err, bold = bold }              -- error
  hl.WarningMsg = { fg = c.warning, bold = bold }        -- warning
  hl.StderrMsg = { fg = c.err }
  hl.StdoutMsg = { fg = c.fg_main }

  -- Search ---------------------------------------------------------------
  hl.Search = { fg = c.fg_search_lazy, bg = c.bg_search_lazy }            -- `lazy-highlight'
  hl.IncSearch = { fg = c.fg_search_current, bg = c.bg_search_current }   -- `isearch'
  hl.CurSearch = { fg = c.fg_search_current, bg = c.bg_search_current }   -- `isearch'
  hl.Substitute = { fg = c.fg_search_replace, bg = c.bg_search_replace }  -- `query-replace'

  -- Selection ------------------------------------------------------------
  hl.Visual = { fg = c.fg_region, bg = c.bg_region }
  hl.VisualNOS = { fg = c.fg_region, bg = c.bg_region }

  -- Paren matching -------------------------------------------------------
  -- show-paren-match: :background bg-paren-match :foreground fg-paren-match
  -- (= fg-main).  One variant pairs it with a mid-tone bg-paren-match that
  -- no palette foreground reaches WCAG AA against, so there fall back to the
  -- other upstream paren background, show-paren-match-expression's
  -- bg-paren-expression.
  local paren_bg = c.bg_paren_match
  if contrast_ratio(c.fg_paren_match, paren_bg) < 4.5 then
    paren_bg = c.bg_paren_expression
  end
  local paren = { fg = c.fg_paren_match, bg = paren_bg }
  if c.underline_paren_match ~= c.none then
    paren.sp = c.underline_paren_match
    paren.underline = true
  end
  hl.MatchParen = paren

  -- Popup menu -----------------------------------------------------------
  hl.Pmenu = { fg = c.fg_main, bg = c.bg_popup }
  hl.PmenuSel = { fg = c.fg_main, bg = c.bg_completion }            -- completion-selected
  hl.PmenuKind = { fg = c.docstring, bg = c.bg_popup, italic = italic }
  hl.PmenuKindSel = { fg = c.docstring, bg = c.bg_completion, italic = italic }
  hl.PmenuExtra = { fg = c.fg_dim, bg = c.bg_popup }
  hl.PmenuExtraSel = { fg = c.fg_main, bg = c.bg_completion }      -- completion-selected
  hl.PmenuSbar = { bg = c.bg_inactive }
  hl.PmenuThumb = { bg = c.fg_alt }
  hl.PmenuMatch = { fg = c.fg_completion_match_0, bold = bold }    -- completion-match-0
  hl.PmenuMatchSel = { fg = c.fg_completion_match_0, bold = bold } -- completions-common-part / orderless
  hl.PmenuBorder = { fg = c.border, bg = c.bg_popup }
  hl.PmenuShadow = { bg = c.bg_dim }
  hl.PmenuShadowThrough = { bg = c.bg_dim }
  hl.ComplMatchIns = { fg = c.fg_completion_match_1, bold = bold }  -- completion-match-1
  hl.ComplHint = { fg = c.fg_dim }
  hl.ComplHintMore = { fg = c.fg_dim, italic = italic }
  hl.PreInsert = { fg = c.fg_dim }
  hl.SnippetTabstop = { fg = c.fg_main, bg = c.bg_active }
  hl.SnippetTabstopActive = { fg = c.fg_main, bg = c.bg_region }

  -- Status line ----------------------------------------------------------
  -- mode-line: no bold; upstream draws a box in the border colour, with an
  -- underline fallback on terminals (used here, Neovim has no box attribute).
  hl.StatusLine = { fg = c.fg_mode_line_active, bg = c.bg_mode_line_active, underline = true, sp = c.border_mode_line_active }
  hl.StatusLineNC = { fg = c.fg_mode_line_inactive, bg = c.bg_mode_line_inactive, underline = true, sp = c.border_mode_line_inactive }
  hl.StatusLineTerm = { link = "StatusLine" }
  hl.StatusLineTermNC = { link = "StatusLineNC" }

  -- Tab line -------------------------------------------------------------
  hl.TabLine = { fg = c.fg_main, bg = c.bg_tab_bar }
  hl.TabLineFill = { bg = c.bg_tab_bar }
  hl.TabLineSel = { fg = c.fg_main, bg = c.bg_tab_current, bold = bold }  -- tab-line-tab-current

  -- Window separators ----------------------------------------------------
  hl.WinSeparator = { fg = c.border }
  hl.VertSplit = { link = "WinSeparator" }

  -- Folds ----------------------------------------------------------------
  hl.Folded = { fg = c.fg_dim, bg = c.bg_dim }

  -- Diffs ----------------------------------------------------------------
  hl.DiffAdd = { fg = c.fg_added, bg = c.bg_added }              -- diff-added
  hl.DiffChange = { fg = c.fg_changed, bg = c.bg_changed }       -- diff-changed
  hl.DiffDelete = { fg = c.fg_removed, bg = c.bg_removed }       -- diff-removed
  hl.DiffText = { fg = c.fg_changed, bg = c.bg_changed_refine }  -- diff-refine-changed
  hl.DiffTextAdd = { link = "DiffText" }
  hl.Added = { fg = c.fg_added, bg = c.bg_added }
  hl.Changed = { fg = c.fg_changed, bg = c.bg_changed }
  hl.Removed = { fg = c.fg_removed, bg = c.bg_removed }

  -- Spelling -------------------------------------------------------------
  hl.SpellBad = { sp = c.underline_err, undercurl = true }      -- flyspell-incorrect
  hl.SpellCap = { sp = c.underline_warning, undercurl = true }  -- flyspell-duplicate
  hl.SpellLocal = { sp = c.underline_note, undercurl = true }
  hl.SpellRare = { sp = c.underline_note, undercurl = true }

  -- Misc UI --------------------------------------------------------------
  hl.QuickFixLine = { bg = c.bg_hl_line }
  hl.WildMenu = { fg = c.fg_main, bg = c.bg_completion }
  hl.Menu = { fg = c.fg_main, bg = c.bg_active }
  hl.Tooltip = { fg = c.fg_main, bg = c.bg_active }
  hl.Scrollbar = { fg = c.border, bg = c.bg_main }
  hl.healthError = { fg = c.err }
  hl.healthWarning = { fg = c.warning }
  hl.healthSuccess = { fg = c.info }

  return hl
end
