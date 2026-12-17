-- Terminal (ANSI) colours, taken from upstream's `ansi-color' face mapping
-- (see .upstream/modus-themes.el: `bg-term-*' / `fg-term-*').
return {
  apply = function(c)
    local colors = {
      c.bg_term_black,
      c.bg_term_red,
      c.bg_term_green,
      c.bg_term_yellow,
      c.bg_term_blue,
      c.bg_term_magenta,
      c.bg_term_cyan,
      c.bg_term_white,
      c.bg_term_black_bright,
      c.bg_term_red_bright,
      c.bg_term_green_bright,
      c.bg_term_yellow_bright,
      c.bg_term_blue_bright,
      c.bg_term_magenta_bright,
      c.bg_term_cyan_bright,
      c.bg_term_white_bright,
    }
    for i, hex in ipairs(colors) do
      vim.g["terminal_color_" .. (i - 1)] = hex
    end
  end,
}
