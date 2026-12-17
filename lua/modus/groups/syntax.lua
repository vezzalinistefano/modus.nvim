-- Legacy syntax groups (:h group-name) plus diff, git-commit and markdown
-- helpers.
--
-- These mirror the Emacs font-lock faces in modus-themes.el:
--   font-lock-comment-face     -> Comment        font-lock-string-face  -> String
--   font-lock-constant-face    -> Constant       font-lock-number-face  -> Number
--   font-lock-function-name-face -> Function     font-lock-variable-name-face -> Identifier
--   font-lock-keyword-face     -> Statement      font-lock-type-face    -> Type
--   font-lock-builtin-face     -> Special        font-lock-preprocessor-face -> PreProc
--   font-lock-doc-face         -> SpecialComment font-lock-warning-face -> Debug
--   hl-todo                    -> Todo           underline              -> Underlined

local M = {}

local function styled(base, extra)
  if extra == nil then return base end
  return vim.tbl_extend("force", base, extra)
end

return function(c, opts)
  local hl = {}
  local styles = opts.styles or {}
  local italic = opts.italic_constructs
  local bold = opts.bold_constructs

  -- Core font-lock groups --------------------------------------------------
  hl.Comment = styled({ fg = c.comment, italic = italic }, styles.comments)
  hl.Constant = { fg = c.constant }                                   -- font-lock-constant
  hl.String = styled({ fg = c.string }, styles.strings)
  hl.Character = styled({ fg = c.string }, styles.strings)
  hl.Number = { fg = c.number }
  hl.Boolean = { fg = c.constant }
  hl.Float = { fg = c.number }
  hl.Identifier = styled({ fg = c.variable }, styles.variables)
  hl.Function = styled({ fg = c.fnname }, styles.functions)
  hl.Statement = styled({ fg = c.keyword, bold = bold }, styles.keywords)
  hl.Conditional = { link = "Statement" }
  hl.Repeat = { link = "Statement" }
  hl.Label = { link = "Statement" }
  hl.Operator = { fg = c.operator }
  hl.Keyword = { link = "Statement" }
  hl.Exception = { link = "Statement" }
  hl.PreProc = { fg = c.preprocessor }
  hl.Include = { link = "PreProc" }
  hl.Define = { link = "PreProc" }
  hl.Macro = { link = "PreProc" }
  hl.PreCondit = { link = "PreProc" }
  hl.Type = styled({ fg = c.type, bold = bold }, styles.types)
  hl.StorageClass = { link = "Type" }
  hl.Structure = { link = "Type" }
  hl.Typedef = { link = "Type" }
  hl.Special = { fg = c.builtin, bold = bold }                         -- font-lock-builtin
  hl.SpecialChar = { fg = c.builtin, bold = bold }
  hl.Tag = { fg = c.keyword }
  hl.Delimiter = { fg = c.delimiter }
  hl.SpecialComment = styled({ fg = c.comment, italic = italic }, styles.comments)
  hl.Debug = { fg = c.warning, bold = bold }                           -- font-lock-warning-face
  hl.Underlined = { underline = true, sp = c.fg_dim }                  -- Emacs `underline'
  hl.Error = { fg = c.err, bold = bold }                               -- Emacs `error'
  hl.Todo = { fg = c.prose_todo, bold = bold, italic = italic }        -- hl-todo

  -- Markdown (runtime syntax/markdown.vim) ---------------------------------
  local headings = { c.fg_heading_1, c.fg_heading_2, c.fg_heading_3, c.fg_heading_4, c.fg_heading_5, c.fg_heading_6 }
  for level = 1, 6 do
    hl["markdownH" .. level] = { fg = headings[level], bold = true }
  end
  hl.markdownHeadingDelimiter = { fg = c.fg_dim }
  hl.markdownHeadingRule = { fg = c.fg_dim }
  hl.markdownBold = { bold = true }
  hl.markdownBoldDelimiter = { fg = c.fg_dim }
  hl.markdownItalic = { italic = true }
  hl.markdownItalicDelimiter = { fg = c.fg_dim }
  hl.markdownBoldItalic = { bold = true, italic = true }
  hl.markdownBoldItalicDelimiter = { fg = c.fg_dim }
  hl.markdownCode = { fg = c.fg_prose_code, bg = c.bg_prose_code }
  hl.markdownCodeBlock = { bg = c.bg_prose_block_contents }
  hl.markdownCodeDelimiter = { fg = c.fg_dim }
  hl.markdownLanguage = { fg = c.fg_prose_block_delimiter, bg = c.bg_prose_block_delimiter }
  hl.markdownHighlighting = { fg = c.fg_main, bg = c.bg_hover_secondary }
  hl.markdownLineBreak = { fg = c.err, underline = true }
  hl.markdownEscape = { fg = c.err }
  hl.markdownError = { fg = c.err }
  hl.markdownRule = { fg = c.fg_dim }
  hl.markdownListMarker = { fg = c.fg_dim }
  hl.markdownBlockquote = { fg = c.docstring, italic = italic }
  hl.markdownLink = { fg = c.fg_link, underline = true, sp = c.underline_link }
  hl.markdownLinkText = { fg = c.fg_link, underline = true, sp = c.underline_link }
  hl.markdownLinkTextDelimiter = { fg = c.fg_dim }
  hl.markdownUrl = { fg = c.fg_link }
  hl.markdownAutolink = { link = "markdownUrl" }
  hl.markdownLinkDelimiter = { fg = c.fg_dim }
  hl.markdownFootnote = { link = "markdownLink" }
  hl.markdownFootnoteDefinition = { fg = c.fg_dim }
  hl.markdownId = { fg = c.fg_dim }
  hl.markdownIdDeclaration = { link = "markdownId" }
  hl.markdownTable = { fg = c.prose_table }
  hl.markdownTableHead = { fg = c.prose_table, bold = bold }
  hl.markdownTableDelimiter = { fg = c.fg_dim }
  hl.markdownHtmlTag = { fg = c.fg_dim }
  hl.markdownHtmlComment = { link = "Comment" }
  hl.markdownMissingLink = { fg = c.warning }

  -- Diff (runtime syntax/diff.vim) -----------------------------------------
  hl.diffAdded = { link = "Added" }
  hl.diffRemoved = { link = "Removed" }
  hl.diffChanged = { link = "Changed" }
  hl.diffFile = { bold = bold }                       -- diff-file-header (modus-themes-bold)
  hl.diffOldFile = { link = "diffFile" }
  hl.diffNewFile = { link = "diffFile" }
  hl.diffIndexLine = { italic = italic }              -- diff-index (modus-themes-slant)
  hl.diffLine = { bold = bold, bg = c.bg_inactive }   -- diff-hunk-header
  hl.diffSubname = { fg = c.preprocessor }
  hl.diffComment = { link = "Comment" }
  hl.diffOnly = { fg = c.constant }
  hl.diffIdentical = { fg = c.constant }
  hl.diffDiffer = { fg = c.constant }
  hl.diffBDiffer = { fg = c.constant }
  hl.diffIsA = { fg = c.constant }
  hl.diffNoEOL = { fg = c.constant }
  hl.diffCommon = { fg = c.constant }
  hl.diffError = { fg = c.err }

  -- Git commit (runtime syntax/gitcommit.vim) ------------------------------
  hl.gitcommitSummary = { fg = c.info, bold = true }  -- commit-summary heading
  hl.gitcommitFirstLine = { link = "gitcommitSummary" }
  hl.gitcommitComment = { link = "Comment" }
  hl.gitcommitHeader = { fg = c.comment, bold = bold, italic = italic } -- git-commit-comment-heading
  hl.gitcommitNoChanges = { link = "gitcommitHeader" }
  hl.gitcommitOnBranch = { link = "gitcommitComment" }
  hl.gitcommitBranch = { fg = c.accent_0, italic = italic }             -- git-commit-comment-branch-local
  hl.gitcommitNoBranch = { link = "gitcommitBranch" }
  hl.gitcommitType = { fg = c.type }
  hl.gitcommitSelectedType = { link = "gitcommitType" }
  hl.gitcommitDiscardedType = { link = "gitcommitType" }
  hl.gitcommitUnmergedType = { link = "gitcommitType" }
  hl.gitcommitFile = { fg = c.accent_2 }
  hl.gitcommitUntrackedFile = { link = "gitcommitFile" }
  hl.gitcommitSelectedFile = { fg = c.fg_mark_select, bold = true }
  hl.gitcommitDiscardedFile = { fg = c.fg_mark_delete, bold = true }
  hl.gitcommitUnmergedFile = { fg = c.fg_mark_other, bold = true }
  hl.gitcommitArrow = { link = "gitcommitComment" }
  hl.gitcommitHash = { fg = c.identifier }
  hl.gitcommitTrailerToken = { fg = c.keyword }
  hl.gitcommitBlank = { fg = c.err }
  hl.gitcommitOverflow = { link = "Error" }
  hl.gitcommitAuthor = { link = "gitcommitHeader" }

  return hl
end
