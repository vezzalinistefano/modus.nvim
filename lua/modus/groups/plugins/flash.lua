-- flash.nvim
-- Labels use the modus search-current face, matches search-lazy, backdrop dims
-- the rest of the buffer.
return function(c, opts)
  return {
    Flash = { fg = c.fg_search_static, bg = c.bg_search_static },
    FlashBackdrop = { fg = c.fg_dim },
    FlashColor = { fg = c.fg_search_lazy, bg = c.bg_search_lazy },
    FlashLabel = { fg = c.fg_search_current, bg = c.bg_search_current, bold = true },
    FlashMatch = { fg = c.fg_search_lazy, bg = c.bg_search_lazy },
    FlashCurrent = { fg = c.fg_search_current, bg = c.bg_search_current, bold = true },
    FlashCursor = { fg = c.cursor, bg = c.fg_main },
    FlashPrompt = { fg = c.fg_prompt, bg = c.bg_popup },
    FlashPromptIcon = { fg = c.fg_prompt, bg = c.bg_popup },
  }
end
