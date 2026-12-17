# modus.nvim — contributor contract

A Neovim (0.10+) Lua port of Protesilaos Stavrou's Modus themes (GPL-3.0).
Upstream source of truth: https://github.com/protesilaos/modus-themes
Raw files: https://raw.githubusercontent.com/protesilaos/modus-themes/main/<file>.el
  modus-operandi-theme.el, modus-operandi-tinted-theme.el,
  modus-operandi-deuteranopia-theme.el, modus-operandi-tritanopia-theme.el,
  modus-vivendi-theme.el, modus-vivendi-tinted-theme.el,
  modus-vivendi-deuteranopia-theme.el, modus-vivendi-tritanopia-theme.el,
  modus-themes.el (face definitions: how Emacs faces use the semantic names)

Do NOT invent colours. Every hex value comes from upstream.

LOCAL COPIES ARE ALREADY DOWNLOADED in .upstream/ — read them there, do not curl.
IMPORTANT (upstream v5): the per-variant *-theme.el files are thin wrappers.
All palettes live in .upstream/modus-themes.el as
`(defconst modus-themes-<variant>-palette (append '(...) modus-themes-common-palette-mappings))`
and every variant ALSO gets `modus-themes-common-palette-mappings` (line ~597).
Variant-specific entries win over common ones.

## Layout (do not edit files you do not own)
- lua/modus/init.lua, config.lua, palette.lua, groups/init.lua, colors/*  — orchestrator owns
- lua/modus/palettes/<variant>.lua                                         — worker `palettes`
- lua/modus/groups/{editor,syntax,diagnostics,lsp}.lua                     — worker `editor`
- lua/modus/groups/treesitter.lua, groups/plugins/*.lua, lua/modus/terminal.lua — worker `plugins`

## Palette files
Variant names use underscores: operandi, operandi_tinted, operandi_deuteranopia,
operandi_tritanopia, vivendi, vivendi_tinted, vivendi_deuteranopia, vivendi_tritanopia.

Each file returns:
```lua
return {
  colors = {   -- upstream "basic values": every (name "#hex") entry
    bg_main = "#ffffff", fg_main = "#000000", red = "#a60000", ...
  },
  mappings = { -- upstream "mappings": every (name other-name) entry, value = a name
    keyword = "magenta_cooler", fnname = "magenta", bg_region = "bg_active", ...
  },
}
```
Rules: Emacs `-` becomes `_` in every name and every value. A mapping value
`unspecified` stays the string "unspecified" (resolves to NONE). Mappings may
point at other mappings. Copy the FULL list: all colors and all mappings.

## Group modules
Each module returns `function(c, opts) return { GroupName = spec, ... } end`.
- `c` is the resolved palette: every colour AND every mapping name -> hex string.
  `c.none == "NONE"`, `c.is_dark` boolean, `c.variant` string.
  Indexing an unknown key raises an error — this catches typos, so only use names
  that exist upstream (e.g. c.bg_main, c.fg_dim, c.keyword, c.string, c.fnname,
  c.variable, c.type, c.constant, c.builtin, c.comment, c.docstring, c.preprocessor,
  c.bg_region, c.bg_hl_line, c.bg_mode_line_active, c.fg_line_number_active,
  c.bg_added, c.fg_added, c.bg_removed, c.err, c.warning, c.info, c.underline_err ...).
- spec is a table for nvim_set_hl ({ fg=, bg=, sp=, bold=, italic=, underline=,
  undercurl=, reverse=, link= }) or a string (shorthand for link).
- Prefer the SEMANTIC mapping names (keyword, fnname, bg_completion, ...) over raw
  hues, so variant overrides (tinted / deuteranopia / tritanopia) work automatically.
- Mirror upstream face choices from modus-themes.el where an Emacs equivalent exists
  (e.g. font-lock-keyword-face -> @keyword, region -> Visual, hl-line -> CursorLine,
  mode-line -> StatusLine, line-number-current-line -> CursorLineNr).
- opts is require("modus.config").options. Honour opts.styles.comments/keywords/
  functions/variables/strings/types (merge into the spec with vim.tbl_extend),
  opts.transparent (Normal/NormalNC/SignColumn etc. bg = c.none), opts.dim_inactive
  (NormalNC bg = c.bg_dim), opts.bold_constructs / opts.italic_constructs
  (upstream: keywords/builtins bold, comments/docstrings italic).

## Terminal colours
lua/modus/terminal.lua returns `{ apply = function(c) ... end }` setting
vim.g.terminal_color_0..15 from upstream's ansi-color mapping.

## Verify before declaring done
  nvim --headless -u NONE -l tests/smoke.lua
must print `OK` for all 8 variants with no errors.
