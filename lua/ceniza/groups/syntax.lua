local M = {}

-- Legacy vim syntax groups. One role, one accent. See palette.lua.
--
-- Punctuation deliberately takes fg_dim: colouring operators makes a line
-- louder than its own logic. Every literal value takes moss, so a number and a
-- string are the same kind of thing on screen, because they are.
function M.get(c)
  return {
    Comment      = { fg = c.comment, italic = true },

    Constant     = { fg = c.moss },
    String       = { fg = c.moss },
    Character    = { fg = c.moss },
    Number       = { fg = c.moss },
    Float        = { fg = c.moss },
    Boolean      = { fg = c.moss },

    Identifier   = { fg = c.fg },
    Function     = { fg = c.flint },

    Statement    = { fg = c.clay },
    Conditional  = { fg = c.clay },
    Repeat       = { fg = c.clay },
    Label        = { fg = c.clay },
    Keyword      = { fg = c.clay },
    Exception    = { fg = c.clay },
    Operator     = { fg = c.fg_dim },

    PreProc      = { fg = c.clay },
    Include      = { fg = c.clay },
    Define       = { fg = c.clay },
    Macro        = { fg = c.ash },
    PreCondit    = { fg = c.clay },

    Type         = { fg = c.slate },
    StorageClass = { fg = c.clay },
    Structure    = { fg = c.slate },
    Typedef      = { fg = c.slate },

    Special      = { fg = c.ash },
    SpecialChar  = { fg = c.ash },
    Tag          = { fg = c.clay },
    Delimiter    = { fg = c.fg_dim },
    SpecialComment = { fg = c.comment, italic = true },
    Debug        = { fg = c.error },

    Underlined   = { underline = true },
    Bold         = { bold = true },
    Italic       = { italic = true },
    Ignore       = { fg = c.gutter },
    Error        = { fg = c.error },
    Todo         = { fg = c.bg0, bg = c.warn, bold = true },

    -- markdown / help, the two filetypes a colorscheme gets judged on
    markdownH1   = { fg = c.ash, bold = true },
    markdownH2   = { fg = c.flint, bold = true },
    markdownH3   = { fg = c.slate, bold = true },
    markdownCode = { fg = c.moss },
    markdownCodeBlock = { fg = c.moss },
    markdownLinkText = { fg = c.slate, underline = true },
    markdownUrl  = { fg = c.comment },
    helpHyperTextJump = { fg = c.slate, underline = true },
    helpCommand  = { fg = c.flint },
    helpExample  = { fg = c.moss },
  }
end

return M
