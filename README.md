# modus.nvim

Neovim (0.10+) Lua port of [Modus themes](https://protesilaos.com/emacs/modus-themes)
by Protesilaos Stavrou: highly legible themes that meet WCAG AAA (7:1) contrast.

All 8 variants: `modus-operandi`, `-tinted`, `-deuteranopia`, `-tritanopia`
(light) and `modus-vivendi` + the same three (dark). Palettes are generated
straight from upstream `modus-themes.el` (`tools/gen_palettes.lua`), all 327
named colours and semantic mappings per variant.

```lua
require("modus").setup({
  light = "operandi", dark = "vivendi",   -- used by :colorscheme modus
  transparent = false, dim_inactive = false, terminal_colors = true,
  styles = { comments = { italic = true }, keywords = { bold = false } },
  bold_constructs = false, italic_constructs = false,
  plugins = { all = true },               -- or { all = false, telescope = true }
  on_colors = function(c, variant) end,
  on_highlights = function(hl, c) end,
})
vim.cmd.colorscheme("modus-vivendi-tinted")
```

`require("modus").colors` exposes the resolved palette (e.g. `c.keyword`, `c.bg_region`).

Commands: `:Modus <variant>` (tab-completes), `:Modus toggle` (light ⇄ dark), `:Modus`.

Lualine: `require("lualine").setup({ options = { theme = "modus" } })`.

Extras for other tools, all 8 variants, in `extras/`: kitty, ghostty, alacritty, wezterm,
foot, tmux, fzf. Regenerate with `nvim --headless -u NONE -l tools/gen_extras.lua`.

Every text highlight meets WCAG AA (4.5:1) in every variant
(`nvim --headless -u NONE -l tests/contrast.lua 4.5`). The few places where this
departs from upstream are listed in `log.md`.

Regenerate palettes: put upstream `modus-themes.el` in `.upstream/`, then
`nvim --headless -u NONE -l tools/gen_palettes.lua`. Test:
`nvim --headless -u NONE -l tests/smoke.lua`.

License: GPL-3.0-or-later, same as upstream.
