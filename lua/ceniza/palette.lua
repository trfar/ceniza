local M = {}

-- Ceniza. One palette, three background depths.
--
-- Black, but not flat: the ground is charcoal with a whisper of warmth
-- (hue ~60°, chroma under 0.016), the way ChatGPT and OpenWebUI sit in
-- dark mode once you stop squinting at the greys. Warmth lives in the
-- ground and the ink, never as a full-bleed tint, so a buffer reads as
-- charcoal rather than as a warm theme that happens to be dark.
--
-- The accents carry a little more chroma than a grey-on-grey theme
-- would (0.048 to 0.098), still well under the diagnostics family.
-- Two of them, flint and slate, share a hue and are separated by
-- lightness alone, the way grey scales separate steps.

M.backgrounds = { "hard", "medium", "soft" }

-- The depth everything ships at unless told otherwise: the plugin and the
-- unsuffixed Theodore file.
M.default = "hard"

--- The theme's name at a given depth. Theodore stores a name rather than
--- taking it from the filename, so two depths installed under one name
--- collide on a single entry.
--- @param bg string
--- @return string
function M.name(bg)
  return bg == M.default and "ceniza" or ("ceniza-" .. bg)
end

-- The ground: warm charcoal, chroma 0.004 to 0.016 at every step.
-- `medium` bg0 is #151211, a shade warmer and darker than the #171717
-- ChatGPT and OpenWebUI use; `hard` goes darker still, `soft` lifts
-- toward the greys people keep for years.
M.grounds = {
  hard = {
    bg_deep = "#0a0908", -- L 0.141 · floats, sidebars
    bg0     = "#130f0d", -- L 0.173 · editor
    bg1     = "#1a1613", -- L 0.204 · cursorline
    bg2     = "#252019", -- L 0.247 · statusline
    bg3     = "#312b26", -- L 0.294 · splits
    bg4     = "#413a33", -- L 0.353 · hover
    bg5     = "#534a41", -- L 0.415 · float edges
  },
  medium = {
    bg_deep = "#0f0d0c", -- L 0.161
    bg0     = "#151211", -- L 0.185
    bg1     = "#1d1916", -- L 0.217
    bg2     = "#28231f", -- L 0.260
    bg3     = "#352f2a", -- L 0.310
    bg4     = "#463f37", -- L 0.372
    bg5     = "#584f46", -- L 0.434
  },
  soft = {
    bg_deep = "#141211", -- L 0.184
    bg0     = "#1b1816", -- L 0.212
    bg1     = "#23201d", -- L 0.246
    bg2     = "#2e2a26", -- L 0.288
    bg3     = "#3a352f", -- L 0.332
    bg4     = "#4a423a", -- L 0.385
    bg5     = "#5e554b", -- L 0.455
  },
}

-- Ink. Shared by every depth, so a screenshot at one depth is recognisable as
-- the same theme as a screenshot at another.
--
-- comment sits at 3.74:1 on hard, deliberately under AA: a comment as loud as
-- the code it explains is noise.
M.ink = {
  fg      = "#ece3d6", -- L 0.919 · 15.00:1 on hard
  fg_dim  = "#aba29a", -- L 0.718 ·  7.59:1 · operators, delimiters
  comment = "#756d63", -- L 0.539 ·  3.74:1 · quiet on purpose
  gutter  = "#504a44", -- L 0.413 ·  2.18:1 · line numbers, inlay
}

-- The five accents, in order of lightness. One role each, and no role needs
-- bold or italic to be read.
M.accents = {
  flint = "#a3c8e0", -- 236.8° · L 0.814 · C 0.052 · functions, methods, calls
  ash   = "#d3bd9f", --  75.5° · L 0.809 · C 0.048 · properties, fields, params, UI
  moss  = "#9cbd94", -- 139.6° · L 0.763 · C 0.068 · every literal value
  clay  = "#d6956a", --  54.0° · L 0.724 · C 0.098 · keywords, control flow, storage
  slate = "#84a6c4", -- 245.4° · L 0.711 · C 0.058 · types, classes, constructors
}

-- Diagnostics are a separate family, all of them carrying more chroma than
-- any accent, so an error never wears the same muted red as a keyword.
M.semantic = {
  error = "#dd6f6f", --  21.4° · C 0.138
  warn  = "#e0ac45", --  81.4° · C 0.132
  ok    = "#74b984", -- 150.6° · C 0.104
  hint  = "#67bdbd", -- 195.6° · C 0.083
  info  = "#74aede", -- 244.5° · C 0.093
}

-- Tinted grounds for diff and visual, per depth, kept near-neutral so a
-- selection lifts off the editor by the same amount whichever ground is
-- under it.
M.tints = {
  hard   = { vis = "#221c18", add = "#1d221b", del = "#261d1a", mod = "#1c2128" },
  medium = { vis = "#292421", add = "#242a20", del = "#2d221d", mod = "#242a31" },
  soft   = { vis = "#322c27", add = "#2c3228", del = "#362a24", mod = "#2a3039" },
}

-- Derived from the accents and not one of them: it fills ANSI slot 5 and
-- never touches a token, so it stays out of M.accents.
M.spectral = {
  dusk        = "#a38fc0", -- 303.1° · L 0.685 · ANSI slot 5
  dusk_bright = "#b8a4d4", -- same hue, L +0.07
}

local INFO_BRIGHT = "#a3c9ec" -- info, L +0.09

-- Resolve a background name into a full colour table. Terminal slots are
-- derived from the accents rather than restated, so they cannot drift.
function M.get(name)
  local ground = M.grounds[name] or M.grounds.hard
  local c = vim.tbl_extend("force", {},
    vim.deepcopy(ground),
    vim.deepcopy(M.ink),
    vim.deepcopy(M.accents),
    vim.deepcopy(M.semantic),
    vim.deepcopy(M.spectral),
    vim.deepcopy(M.tints[name] or M.tints.hard))

  c.none = "NONE"

  c.terminal_black          = c.bg1
  c.terminal_red            = c.clay
  c.terminal_green          = c.moss
  c.terminal_yellow         = c.ash
  c.terminal_blue           = c.info
  c.terminal_magenta        = c.dusk
  c.terminal_cyan           = c.slate
  c.terminal_white          = c.fg_dim
  c.terminal_bright_black   = c.comment
  c.terminal_bright_red     = c.error
  c.terminal_bright_green   = c.ok
  c.terminal_bright_yellow  = c.warn
  c.terminal_bright_blue    = INFO_BRIGHT
  c.terminal_bright_magenta = c.dusk_bright
  c.terminal_bright_cyan    = c.hint
  c.terminal_bright_white   = c.fg

  return c
end

-- Default, for anything that wants a table without asking.
M.colors = M.get("hard")

return M