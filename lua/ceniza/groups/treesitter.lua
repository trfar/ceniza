local M = {}

function M.get(c)
  return {
    -- identifiers. A declared name stays uncoloured: what a thing is called is
    -- not a role, and leaving names in fg is what lets the five accent read.
    ["@variable"]              = { fg = c.fg },
    ["@variable.builtin"]      = { fg = c.clay },
    -- ash carries everything you reach through a dot or a signature, which is
    -- most of what you actually read, so that is where the warmth goes
    ["@variable.parameter"]    = { fg = c.ash },
    ["@variable.parameter.builtin"] = { fg = c.ash },
    ["@variable.member"]       = { fg = c.ash },
    ["@property"]             = { fg = c.ash },
    ["@field"]                = { fg = c.ash },

    -- constants: the name is not coloured, the value is
    ["@constant"]              = { fg = c.fg },
    ["@constant.builtin"]      = { fg = c.moss },
    ["@constant.macro"]        = { fg = c.ash },
    ["@number"]                = { fg = c.moss },
    ["@number.float"]          = { fg = c.moss },
    ["@boolean"]               = { fg = c.moss },

    -- strings, and every other literal, share one accent
    ["@string"]                = { fg = c.moss },
    ["@string.documentation"]  = { fg = c.moss },
    ["@string.regexp"]         = { fg = c.ash },
    ["@string.escape"]         = { fg = c.ash },
    ["@string.special"]        = { fg = c.ash },
    ["@string.special.url"]    = { fg = c.slate, underline = true },
    ["@string.special.path"]   = { fg = c.slate },
    ["@character"]             = { fg = c.moss },
    ["@character.special"]     = { fg = c.ash },

    -- functions. Brass is the lightest thing in the palette because a call is
    -- what you scan a file for.
    ["@function"]              = { fg = c.flint },
    ["@function.builtin"]      = { fg = c.flint },
    ["@function.call"]         = { fg = c.flint },
    ["@function.method"]       = { fg = c.flint },
    ["@function.method.call"]  = { fg = c.flint },
    ["@function.macro"]        = { fg = c.ash },
    ["@constructor"]           = { fg = c.slate },

    -- keywords
    ["@keyword"]               = { fg = c.clay },
    ["@keyword.function"]      = { fg = c.clay },
    ["@keyword.operator"]      = { fg = c.clay },
    ["@keyword.import"]        = { fg = c.clay },
    ["@keyword.type"]          = { fg = c.clay },
    ["@keyword.modifier"]      = { fg = c.clay },
    ["@keyword.repeat"]        = { fg = c.clay },
    ["@keyword.conditional"]   = { fg = c.clay },
    ["@keyword.conditional.ternary"] = { fg = c.fg_dim },
    ["@keyword.exception"]     = { fg = c.clay },
    ["@keyword.coroutine"]     = { fg = c.clay },
    ["@keyword.debug"]         = { fg = c.error },
    ["@keyword.directive"]     = { fg = c.clay },
    ["@keyword.directive.define"] = { fg = c.clay },
    ["@keyword.return"]        = { fg = c.clay },
    ["@label"]                 = { fg = c.clay },

    -- types. slate is the dimmest and least saturated thing here, so a type
    -- annotation sits behind the code it annotates instead of in front of it.
    ["@type"]                  = { fg = c.slate },
    ["@type.builtin"]          = { fg = c.slate },
    ["@type.definition"]       = { fg = c.slate },
    ["@attribute"]             = { fg = c.ash },
    ["@attribute.builtin"]     = { fg = c.ash },
    ["@module"]                = { fg = c.slate },
    ["@module.builtin"]        = { fg = c.slate },

    -- operators, punctuation: quiet on purpose
    ["@operator"]              = { fg = c.fg_dim },
    ["@punctuation.delimiter"] = { fg = c.fg_dim },
    ["@punctuation.bracket"]   = { fg = c.fg_dim },
    ["@punctuation.special"]   = { fg = c.ash },

    -- comments
    ["@comment"]               = { fg = c.comment, italic = true },
    ["@comment.documentation"] = { fg = c.comment, italic = true },
    ["@comment.error"]         = { fg = c.bg0, bg = c.error, bold = true },
    ["@comment.warning"]       = { fg = c.bg0, bg = c.warn, bold = true },
    ["@comment.todo"]          = { fg = c.bg0, bg = c.info, bold = true },
    ["@comment.note"]          = { fg = c.bg0, bg = c.hint, bold = true },

    -- markup. Six heading levels out of five accent, so the last one steps
    -- down to fg_dim rather than repeating a accent.
    ["@markup"]                = { fg = c.fg },
    ["@markup.strong"]         = { bold = true },
    ["@markup.italic"]         = { italic = true },
    ["@markup.strikethrough"]  = { strikethrough = true },
    ["@markup.underline"]      = { underline = true },
    ["@markup.heading"]        = { fg = c.ash, bold = true },
    ["@markup.heading.1"]      = { fg = c.ash, bold = true },
    ["@markup.heading.2"]      = { fg = c.flint, bold = true },
    ["@markup.heading.3"]      = { fg = c.slate, bold = true },
    ["@markup.heading.4"]      = { fg = c.moss, bold = true },
    ["@markup.heading.5"]      = { fg = c.clay, bold = true },
    ["@markup.heading.6"]      = { fg = c.fg_dim, bold = true },
    ["@markup.quote"]          = { fg = c.comment, italic = true },
    ["@markup.math"]           = { fg = c.moss },
    ["@markup.link"]           = { fg = c.slate },
    ["@markup.link.label"]     = { fg = c.slate },
    ["@markup.link.url"]       = { fg = c.comment, underline = true },
    ["@markup.raw"]            = { fg = c.moss },
    ["@markup.raw.block"]      = { fg = c.moss },
    ["@markup.list"]           = { fg = c.ash },
    ["@markup.list.checked"]   = { fg = c.ok },
    ["@markup.list.unchecked"] = { fg = c.comment },

    -- tags (html, jsx, svelte, vue). An attribute is a field, so it is ash.
    ["@tag"]                   = { fg = c.clay },
    ["@tag.builtin"]           = { fg = c.clay },
    ["@tag.attribute"]         = { fg = c.ash },
    ["@tag.delimiter"]         = { fg = c.fg_dim },

    -- diff
    ["@diff.plus"]             = { fg = c.ok },
    ["@diff.minus"]            = { fg = c.error },
    ["@diff.delta"]            = { fg = c.info },

    -- misc
    ["@none"]                  = { fg = c.fg },
    ["@error"]                 = { fg = c.error },
  }
end

return M
