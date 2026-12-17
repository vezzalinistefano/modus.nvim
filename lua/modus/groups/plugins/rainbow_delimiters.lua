-- rainbow-delimiters.nvim
-- Uses the upstream rainbow-0..8 mappings, which are designed as foregrounds
-- on `bg-main'.  A few rainbow mappings are "intense" accents that fall below
-- WCAG AA 4.5:1 on a light background (rainbow-2 cyan, rainbow-4 yellow), so
-- those named groups fall back to the same-hue semantic colour that is safe on
-- bg-main.  Mirrors rainbow-delimiters-depth-N-face in modus-themes.el.
return function(c, opts)
  return {
    RainbowDelimiterRed = { fg = c.rainbow_3 },
    RainbowDelimiterOrange = { fg = c.rainbow_8 },
    RainbowDelimiterYellow = { fg = c.yellow_warmer },
    RainbowDelimiterGreen = { fg = c.green },
    RainbowDelimiterBlue = { fg = c.rainbow_7 },
    RainbowDelimiterViolet = { fg = c.rainbow_5 },
    RainbowDelimiterCyan = { fg = c.cyan },
  }
end
