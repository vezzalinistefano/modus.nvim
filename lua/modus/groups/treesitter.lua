-- nvim-treesitter captures.
--
-- Colours come from the resolved Modus palette (semantic names), mirroring the
-- equivalent Emacs faces in .upstream/modus-themes.el where one exists:
--   font-lock-keyword-face     -> @keyword
--   font-lock-builtin-face     -> @variable.builtin / @function.builtin
--   font-lock-constant-face    -> @constant
--   font-lock-number-face      -> @number
--   font-lock-function-name    -> @function
--   font-lock-variable-name    -> @variable
--   font-lock-property-name    -> @property / @variable.member
--   font-lock-type-face        -> @type
--   font-lock-string-face      -> @string
--   font-lock-doc-face         -> @string.documentation / @comment.documentation
--   font-lock-comment-face     -> @comment
--   font-lock-preprocessor     -> @keyword.import / @keyword.directive
--   markdown/org/markup faces  -> @markup.*
--   diff-mode / magit faces    -> @diff.*
--   web-mode-html-tag-face     -> @tag
return function(c, opts)
  local styles = opts.styles or {}
  local hl = {}

  local function add(name, spec, style)
    hl[name] = style and vim.tbl_extend("force", spec, style) or spec
  end

  local comments = styles.comments
  local keywords = styles.keywords
  local functions = styles.functions
  local variables = styles.variables
  local strings = styles.strings
  local types = styles.types

  -- Upstream `modus-themes-bold-constructs' bolds keywords and builtins.  It is
  -- folded into the base spec so user `styles' still win when merged.
  local function kw(spec)
    if opts.bold_constructs then
      return vim.tbl_extend("force", spec, { bold = true })
    end
    return spec
  end

  ---------------------------------------------------------------- variables
  add("@variable", { fg = c.variable }, variables)
  add("@variable.builtin", kw({ fg = c.builtin }), variables)
  add("@variable.parameter", { fg = c.variable }, variables)
  add("@variable.parameter.builtin", { fg = c.builtin }, variables)
  add("@variable.member", { fg = c.property }, variables)

  ---------------------------------------------------------------- constants
  add("@constant", { fg = c.constant })
  add("@constant.builtin", { fg = c.constant })
  add("@constant.macro", { fg = c.preprocessor })

  ---------------------------------------------------------------- modules
  add("@module", { fg = c.type })
  add("@module.builtin", { fg = c.builtin })
  add("@label", { fg = c.type })

  ---------------------------------------------------------------- literals
  add("@string", { fg = c.string }, strings)
  add("@string.documentation", { fg = c.docstring }, strings)
  add("@string.escape", { fg = c.rx_backslash }, strings)
  add("@string.regexp", { fg = c.string }, strings)
  add("@string.special", { fg = c.rx_construct }, strings)
  add("@string.special.symbol", { fg = c.constant }, strings)
  add("@string.special.key", { fg = c.property }, strings)
  add("@string.special.url", { fg = c.fg_link, underline = true, sp = c.underline_link })
  add("@string.special.path", { fg = c.string }, strings)
  add("@character", { fg = c.string }, strings)
  add("@character.special", { fg = c.rx_backslash }, strings)
  add("@boolean", { fg = c.constant })
  add("@number", { fg = c.number })
  add("@number.float", { fg = c.number })

  ------------------------------------------------------------------- types
  add("@type", { fg = c.type }, types)
  add("@type.builtin", { fg = c.type }, types)
  add("@type.definition", { fg = c.type }, types)
  add("@type.qualifier", { fg = c.keyword }, keywords)
  add("@attribute", { fg = c.preprocessor })
  add("@attribute.builtin", { fg = c.builtin })
  add("@property", { fg = c.property })

  --------------------------------------------------------------- functions
  add("@function", { fg = c.fnname }, functions)
  add("@function.builtin", kw({ fg = c.builtin }), functions)
  add("@function.call", { fg = c.fnname_call }, functions)
  add("@function.macro", { fg = c.preprocessor }, functions)
  add("@function.method", { fg = c.fnname }, functions)
  add("@function.method.call", { fg = c.fnname_call }, functions)
  add("@constructor", { fg = c.type }, functions)
  add("@operator", { fg = c.operator })

  ---------------------------------------------------------------- keywords
  add("@keyword", kw({ fg = c.keyword }), keywords)
  add("@keyword.coroutine", kw({ fg = c.keyword }), keywords)
  add("@keyword.function", kw({ fg = c.keyword }), keywords)
  add("@keyword.operator", kw({ fg = c.keyword }), keywords)
  add("@keyword.import", { fg = c.preprocessor }, keywords)
  add("@keyword.type", kw({ fg = c.keyword }), keywords)
  add("@keyword.modifier", kw({ fg = c.keyword }), keywords)
  add("@keyword.repeat", kw({ fg = c.keyword }), keywords)
  add("@keyword.return", kw({ fg = c.keyword }), keywords)
  add("@keyword.debug", { fg = c.warning }, keywords)
  add("@keyword.exception", kw({ fg = c.keyword }), keywords)
  add("@keyword.conditional", kw({ fg = c.keyword }), keywords)
  add("@keyword.conditional.ternary", kw({ fg = c.keyword }), keywords)
  add("@keyword.directive", { fg = c.preprocessor }, keywords)
  add("@keyword.directive.define", { fg = c.preprocessor }, keywords)
  add("@keyword.storage", kw({ fg = c.keyword }), keywords)

  ------------------------------------------------------------- punctuation
  add("@punctuation", { fg = c.punctuation })
  add("@punctuation.delimiter", { fg = c.delimiter })
  add("@punctuation.bracket", { fg = c.bracket })
  add("@punctuation.special", { fg = c.punctuation })

  ---------------------------------------------------------------- comments
  add("@comment", { fg = c.comment }, comments)
  add("@comment.documentation", { fg = c.docstring }, comments)
  add("@comment.error", { fg = c.fg_prominent_err, bg = c.bg_prominent_err, bold = true })
  add("@comment.warning", { fg = c.fg_prominent_warning, bg = c.bg_prominent_warning, bold = true })
  add("@comment.note", { fg = c.fg_prominent_note, bg = c.bg_prominent_note, bold = true })
  add("@comment.todo", { fg = c.prose_todo, bold = true, italic = true })

  ----------------------------------------------------------------- markup
  add("@markup.heading", { bold = true })
  add("@markup.heading.1", { fg = c.fg_heading_1, bold = true })
  add("@markup.heading.2", { fg = c.fg_heading_2, bold = true })
  add("@markup.heading.3", { fg = c.fg_heading_3, bold = true })
  add("@markup.heading.4", { fg = c.fg_heading_4, bold = true })
  add("@markup.heading.5", { fg = c.fg_heading_5, bold = true })
  add("@markup.heading.6", { fg = c.fg_heading_6, bold = true })
  add("@markup.heading.7", { fg = c.fg_heading_7, bold = true })
  add("@markup.heading.8", { fg = c.fg_heading_8, bold = true })
  add("@markup.italic", { italic = true })
  add("@markup.strong", { bold = true })
  add("@markup.strikethrough", { strikethrough = true })
  add("@markup.underline", { underline = true })
  add("@markup.quote", { fg = c.docstring })
  add("@markup.raw", { fg = c.fg_prose_code, bg = c.bg_prose_code })
  add("@markup.raw.block", { fg = c.fg_prose_code, bg = c.bg_prose_block_contents })
  add("@markup.raw.markdown_inline", { fg = c.fg_prose_code, bg = c.bg_prose_code })
  add("@markup.link", { fg = c.fg_link, underline = true, sp = c.underline_link })
  add("@markup.link.label", { fg = c.fg_link })
  add("@markup.link.url", { fg = c.fg_link, underline = true, sp = c.underline_link })
  add("@markup.list", { fg = c.fg_main })
  add("@markup.list.checked", { fg = c.prose_done })
  add("@markup.list.unchecked", { fg = c.prose_todo })
  add("@markup.environment", { fg = c.preprocessor })
  add("@markup.environment.name", { fg = c.type })
  add("@markup.math", { fg = c.type })

  ------------------------------------------------------------------- diff
  add("@diff.plus", { fg = c.fg_added, bg = c.bg_added })
  add("@diff.minus", { fg = c.fg_removed, bg = c.bg_removed })
  add("@diff.delta", { fg = c.fg_changed, bg = c.bg_changed })
  add("@diff.delta.moved", { fg = c.fg_changed, bg = c.bg_changed_faint })

 -------------------------------------------------------------------- tags
  add("@tag", { fg = c.fnname })
  add("@tag.builtin", { fg = c.builtin })
  add("@tag.delimiter", { fg = c.fg_dim })
  add("@tag.attribute", { fg = c.variable })

  ------------------------------------------------------------------- misc
  add("@error", { fg = c.err })
  add("@warning", { fg = c.warning })

  return hl
end
