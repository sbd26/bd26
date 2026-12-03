local stl = require("bd26.config").ui.statusline

if not stl.enabled then
  return {}
end

local theme_module = "base2.integrations.statusline." .. stl.theme
return require(theme_module)
