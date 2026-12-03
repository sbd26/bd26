# bd26
NvChad-based all-in-one Neovim plugin.

```
lua/bd26/            ui modules (stl, tabufline, dashboard, cheatsheet, term, themes, ...), options, autocmds, mappings
lua/bd26/config.lua  default ui config (was nvconfig.lua) merged with your lua/custom/ui.lua
lua/bd26/plugin/     init.lua = plugin declarations + lazy loading,  config/ = one file per plugin
lua/base2/           theme engine + integrations + themes (was base46)
```
Use it with the `nvim-starter` config. Edit only `~/.config/nvim/lua/custom/{ui,plugins,mappings,options}.lua`.
GPL-3.0, derived from NvChad (see NOTICE.md).
