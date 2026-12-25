local M = {}

-- The one generated surface: the Theodore theme, at all three depths.
-- test/smoke.lua compares the committed files against a fresh render, so a
-- hand-edited extras/theodore/*.toml is a test failure, not a silent drift.

local palette = require("ceniza.palette")
local theodore = require("ceniza.extras.theodore")

--- Every generated file, keyed by path relative to the repo root.
--- @return table<string, string>
function M.files()
  local out = {}
  for _, bg in ipairs(palette.backgrounds) do
    out["extras/theodore/" .. palette.name(bg) .. ".toml"] = theodore.theodore(bg)
  end
  return out
end

return M