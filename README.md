# ceniza

Charcoal colorscheme for Neovim, plus a matching Theodore theme. The
ground is black with a whisper of warmth, never a flat grey. Five
lively accents, diagnostics kept in a separate higher-chroma family.

## Install

vim.pack (Neovim 0.12+):

```lua
vim.pack.add({ { src = "https://github.com/trfar/ceniza" } })
require("ceniza").setup({ background = "hard" }) -- "hard" | "medium" | "soft"
vim.cmd.colorscheme("ceniza")
```

lazy.nvim:

```lua
{ "trfar/ceniza", lazy = false, priority = 1000,
  config = function() require("ceniza").setup({ background = "hard" }) end }
```

`setup()` is optional. `:help ceniza` for the full options table.

## Depths

Accents never move; only the ground does. `hard` (`#130f0d`) is the
default, `medium` (`#151211`, a shade warmer and darker than the
ChatGPT/OpenWebUI ground), `soft` (`#1b1816`). Every accent and diagnostic clears 4.5:1 on every depth;
only `comment` is deliberately quieter.

```
:CenizaBackground soft
```

## Theodore

Generated from the same palette (accents shared; Theodore's ground is flat black, not the editor's warm charcoal), one file per depth
(`extras/theodore/ceniza{,-medium,-soft}.toml`):

```sh
gh api repos/trfar/ceniza/contents/extras/theodore/ceniza.toml \
  -H "Accept: application/vnd.github.raw+json" \
  > ~/.config/theodore/themes/ceniza.toml
```

Then set `ui.theme = "ceniza"`. The picker lists bundled themes only,
so user themes are selected by name.

## Test

```sh
nvim --headless --noplugin -u NONE -c "set rtp+=." -c "luafile test/smoke.lua"
```

## Licence

MIT.