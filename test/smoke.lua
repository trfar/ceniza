-- Smoke test for the Ceniza colorscheme.
-- Run: nvim --headless --noplugin -u NONE -c "set rtp+=." -c "luafile test/smoke.lua"
-- Exits non-zero on failure (via :cquit) so CI catches it.

local failures = {}

local function check(name, fn)
  local ok, err = pcall(fn)
  if ok then
    print("ok   - " .. name)
  else
    print("FAIL - " .. name .. ": " .. tostring(err))
    table.insert(failures, name)
  end
end

local function reload()
  for _, mod in ipairs({
    "ceniza", "ceniza.palette", "ceniza.extras", "ceniza.extras.theodore",
    "ceniza.groups.editor", "ceniza.groups.syntax",
    "ceniza.groups.treesitter", "ceniza.groups.lsp", "ceniza.groups.integrations",
    "lualine.themes.ceniza",
  }) do
    package.loaded[mod] = nil
  end
end

local BACKGROUNDS = { "hard", "medium", "soft" }

local function lin(v)
  v = v / 255
  return v <= 0.04045 and v / 12.92 or ((v + 0.055) / 1.055) ^ 2.4
end
local function luminance(hex)
  local r, g, b = hex:match("^#(%x%x)(%x%x)(%x%x)$")
  assert(r, "not a hex colour: " .. tostring(hex))
  return 0.2126 * lin(tonumber(r, 16)) + 0.7152 * lin(tonumber(g, 16)) + 0.0722 * lin(tonumber(b, 16))
end
local function ratio(a, b)
  local la, lb = luminance(a), luminance(b)
  local hi, lo = math.max(la, lb), math.min(la, lb)
  return (hi + 0.05) / (lo + 0.05)
end

-- load() pushes every highlight through nvim_set_hl, which throws on a nil or
-- malformed colour. A clean load is therefore the core regression guard.
for _, bg in ipairs(BACKGROUNDS) do
  check("load background: " .. bg, function()
    reload()
    require("ceniza").setup({ background = bg })
    require("ceniza").load()
    assert(vim.g.colors_name == "ceniza", "colors_name not set")
  end)
end

check("unknown background falls back to hard instead of erroring", function()
  reload()
  require("ceniza").setup({ background = "nope" })
  require("ceniza").load()
  assert(require("ceniza").colors.bg0 == require("ceniza.palette").grounds.hard.bg0, "did not fall back")
end)

check("the default is the deepest ground, painted", function()
  reload()
  require("ceniza").setup({})
  require("ceniza").load()
  assert(require("ceniza").config.background == "hard", "default depth drifted from hard")
  assert(vim.api.nvim_get_hl(0, { name = "Normal" }).bg == 0x130f0d, "Normal is not the hard ground")
end)

check("transparent = true strips Normal bg", function()
  reload()
  require("ceniza").setup({ transparent = true })
  require("ceniza").load()
  assert(vim.api.nvim_get_hl(0, { name = "Normal" }).bg == nil, "Normal bg not stripped")
end)

check("dim_inactive dims NormalNC to bg_deep only when asked", function()
  reload()
  require("ceniza").setup({})
  require("ceniza").load()
  assert(vim.api.nvim_get_hl(0, { name = "NormalNC" }).bg == 0x130f0d, "NormalNC moved without dim_inactive")
  require("ceniza").setup({ dim_inactive = true })
  require("ceniza").load()
  assert(vim.api.nvim_get_hl(0, { name = "NormalNC" }).bg == 0x0a0908, "NormalNC is not bg_deep")
end)

check("on_colors and on_highlights get the last word", function()
  reload()
  require("ceniza").setup({ on_colors = function(c) c.bg0 = "#000000" end })
  require("ceniza").load()
  assert(require("ceniza").colors.bg0 == "#000000", "on_colors ignored")
  reload()
  require("ceniza").setup({ on_highlights = function(hl) hl.Comment = { fg = "#123456" } end })
  require("ceniza").load()
  assert(vim.api.nvim_get_hl(0, { name = "Comment" }).fg == 0x123456, "on_highlights ignored")
end)

check(":CenizaBackground switches the live ground and rejects junk", function()
  reload()
  require("ceniza").setup({ background = "hard" })
  require("ceniza").load()
  vim.cmd("CenizaBackground soft")
  assert(require("ceniza").config.background == "soft", "the switch did not take")
  assert(require("ceniza").colors.bg0 == require("ceniza.palette").grounds.soft.bg0, "ground did not switch")
  local ok = pcall(vim.cmd, "CenizaBackground nope")
  assert(not ok, "unknown depth was accepted")
  assert(require("ceniza").config.background == "soft", "config was clobbered by junk")
end)

check("bare colorscheme load works without setup()", function()
  reload()
  vim.cmd("colorscheme ceniza")
  assert(vim.g.colors_name == "ceniza", "colorscheme did not load")
end)

check("the accents do not move with the background", function()
  local p = require("ceniza.palette")
  for _, bg in ipairs(BACKGROUNDS) do
    local c = p.get(bg)
    for name, hex in pairs(p.accents) do
      assert(c[name] == hex, name .. " drifted on " .. bg)
    end
  end
end)

check("no two accents share a hex", function()
  local seen = {}
  for name, hex in pairs(require("ceniza.palette").accents) do
    assert(not seen[hex], "duplicate accent " .. hex .. " on " .. name)
    seen[hex] = name
  end
end)

-- Published ratios, asserted rather than documented: change a hex and this
-- test names the number that has to be updated with it.
local EXPECTED = {
  hard = {
    fg = 15.00, fg_dim = 7.59, comment = 3.74, gutter = 2.18,
    flint = 10.80, ash = 10.48, moss = 9.18, clay = 7.59, slate = 7.47,
    error = 5.97, warn = 9.22, ok = 8.18, hint = 8.70, info = 8.03,
  },
  medium = {
    fg = 14.67, fg_dim = 7.43, comment = 3.66, gutter = 2.13,
    flint = 10.56, ash = 10.25, moss = 8.98, clay = 7.43, slate = 7.31,
    error = 5.84, warn = 9.02, ok = 8.00, hint = 8.51, info = 7.86,
  },
  soft = {
    fg = 13.90, fg_dim = 7.04, comment = 3.47, gutter = 2.02,
    flint = 10.01, ash = 9.71, moss = 8.51, clay = 7.04, slate = 6.92,
    error = 5.53, warn = 8.54, ok = 7.58, hint = 8.07, info = 7.45,
  },
}

for _, bg in ipairs(BACKGROUNDS) do
  check("measured ratios match the published ones on " .. bg, function()
    local c = require("ceniza.palette").get(bg)
    for key, want in pairs(EXPECTED[bg]) do
      local got = ratio(c[key], c.bg0)
      assert(math.abs(got - want) < 0.02,
        string.format("%s is %.2f:1 on %s, published %.2f:1", key, got, bg, want))
    end
  end)

  check("everything but comment and gutter clears 4.5:1 on " .. bg, function()
    local p = require("ceniza.palette")
    local c = p.get(bg)
    for _, set in ipairs({ p.ink, p.accents, p.semantic }) do
      for key in pairs(set) do
        if key ~= "gutter" and key ~= "comment" then
          local r = ratio(c[key], c.bg0)
          assert(r >= 4.5, string.format("%s is %.2f:1 on %s, under the floor", key, r, bg))
        end
      end
    end
    local cm = ratio(c.comment, c.bg0)
    assert(cm < 4.5 and cm > 2.5, string.format("comment is %.2f:1, no longer the quiet one", cm))
  end)

  check("grounds are warm charcoal, never a strong tint, on " .. bg, function()
    for _, hex in pairs(require("ceniza.palette").grounds[bg]) do
      local r, g, b = hex:match("^#(%x%x)(%x%x)(%x%x)$")
      r, g, b = tonumber(r, 16), tonumber(g, 16), tonumber(b, 16)
      assert(r >= g and g >= b, hex .. " is not warm (r >= g >= b expected)")
      assert(r - b <= 20, hex .. " is too tinted for charcoal")
    end
  end)

  check("terminal slots derive from the palette on " .. bg, function()
    local c = require("ceniza.palette").get(bg)
    assert(c.terminal_red == c.clay, "ansi 1 drifted")
    assert(c.terminal_green == c.moss, "ansi 2 drifted")
    assert(c.terminal_yellow == c.ash, "ansi 3 drifted")
    assert(c.terminal_cyan == c.slate, "ansi 6 drifted")
    assert(c.terminal_bright_white == c.fg, "ansi 15 drifted")
    for _, key in ipairs({ "clay", "ash", "flint", "moss", "slate" }) do
      assert(c.terminal_magenta ~= c[key], "ansi 5 collided with " .. key)
    end
  end)
end

check("the role map holds: every accent lands where the README says", function()
  reload()
  require("ceniza").setup({ background = "hard", italic_virtual_text = false })
  require("ceniza").load()
  local c = require("ceniza").colors
  local want = {
    ["@keyword"] = c.clay, ["@function"] = c.flint, ["@function.call"] = c.flint,
    ["@type"] = c.slate, ["@constructor"] = c.slate,
    ["@string"] = c.moss, ["@number"] = c.moss, ["@boolean"] = c.moss,
    ["@property"] = c.ash, ["@field"] = c.ash, ["@variable.parameter"] = c.ash,
    ["Constant"] = c.moss, ["Function"] = c.flint, ["Keyword"] = c.clay, ["Type"] = c.slate,
  }
  for name, hex in pairs(want) do
    local got = vim.api.nvim_get_hl(0, { name = name }).fg
    assert(got == tonumber(hex:sub(2), 16),
      string.format("%s is %s, expected %s", name, got and ("#" .. ("%06x"):format(got)) or "nil", hex))
  end
end)

check("the italic switches do what the options table says", function()
  reload()
  require("ceniza").setup({})
  require("ceniza").load()
  assert(vim.api.nvim_get_hl(0, { name = "Comment" }).italic == true, "comments not italic by default")
  assert(vim.api.nvim_get_hl(0, { name = "LspInlayHint" }).italic ~= true, "virtual text italic by default")
  require("ceniza").setup({ italic_comments = false, italic_virtual_text = true })
  require("ceniza").load()
  assert(vim.api.nvim_get_hl(0, { name = "Comment" }).italic ~= true, "italic_comments ignored")
  assert(vim.api.nvim_get_hl(0, { name = "LspInlayHint" }).italic == true, "italic_virtual_text ignored")
end)

check("the lualine theme loads and tracks the configured depth", function()
  reload()
  require("ceniza").setup({ background = "medium" })
  require("ceniza").load()
  local t = require("lualine.themes.ceniza")
  assert(t.normal.a.bg == require("ceniza.palette").get("medium").ash, "lualine normal block wrong")
end)

check("every committed Theodore file matches a fresh render", function()
  package.loaded["ceniza.extras"] = nil
  for path, body in pairs(require("ceniza.extras").files()) do
    local fd = io.open(path, "r")
    assert(fd, "missing generated file " .. path)
    local on_disk = fd:read("*a")
    fd:close()
    assert(on_disk == body, path .. " is stale; regenerate with scripts/extras.lua")
  end
end)

check("each Theodore depth carries its own flat ground and name", function()
  package.loaded["ceniza.extras"] = nil
  package.loaded["ceniza.extras.theodore"] = nil
  local tg = require("ceniza.extras.theodore").grounds
  local p = require("ceniza.palette")
  for _, bg in ipairs(BACKGROUNDS) do
    local body = require("ceniza.extras").files()["extras/theodore/" .. p.name(bg) .. ".toml"]
    assert(body, "no Theodore file for " .. bg)
    assert(body:find('bg0 = "' .. tg[bg].bg0 .. '"', 1, true), bg .. " file carries the wrong flat bg0")
    -- the Theodore ground is flat black, never the editor's warm charcoal
    local r, g, b = tg[bg].bg0:match("^#(%x%x)(%x%x)(%x%x)$")
    assert(r == g and g == b, tg[bg].bg0 .. " is not neutral grey")
    assert(body:find("# ceniza · " .. bg, 1, true), bg .. " file carries the wrong depth header")
  end
end)

print(("-"):rep(52))
if #failures > 0 then
  print(#failures .. " failing: " .. table.concat(failures, ", "))
  vim.cmd("cquit")
else
  print("all checks passed")
  vim.cmd("quit")
end