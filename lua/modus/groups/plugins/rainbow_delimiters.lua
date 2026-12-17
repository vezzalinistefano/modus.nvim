-- rainbow-delimiters.nvim
-- Named delimiter colours map onto the upstream rainbow-0..8 mappings
-- (mirroring rainbow-delimiters-depth-N-face in modus-themes.el).
return function(c, opts)
  return {
    RainbowDelimiterRed = { fg = c.rainbow_3 },
    RainbowDelimiterOrange = { fg = c.rainbow_4 },
    RainbowDelimiterYellow = { fg = c.rainbow_4 },
    RainbowDelimiterGreen = { fg = c.rainbow_6 },
    RainbowDelimiterBlue = { fg = c.rainbow_7 },
    RainbowDelimiterViolet = { fg = c.rainbow_5 },
    RainbowDelimiterCyan = { fg = c.rainbow_2 },
  }
end
