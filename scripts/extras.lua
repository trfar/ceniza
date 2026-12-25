-- Write extras/theodore/*.toml from lua/ceniza/palette.lua.
--
-- Run: nvim --headless --noplugin -u NONE -c "set rtp+=." -c "luafile scripts/extras.lua" -c q

for path, body in pairs(require("ceniza.extras").files()) do
  vim.fn.mkdir(vim.fn.fnamemodify(path, ":h"), "p")
  local fd = assert(io.open(path, "w"))
  fd:write(body)
  fd:close()
  print("wrote " .. path)
end