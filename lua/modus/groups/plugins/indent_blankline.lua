-- indent-blankline (ibl) v3
-- Indent guides mirror whitespace-indentation (fg-space = border); the scope
-- guide is a touch stronger, whitespace errors use bg-space-err.
return function(c, opts)
  return {
    IblIndent = { fg = c.border },
    IblScope = { fg = c.fg_dim },
    IblWhitespace = { fg = c.border },
  }
end
