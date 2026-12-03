local api = vim.api
local config = require "bd26.config"
local new_cmd = api.nvim_create_user_command

if config.ui.statusline.enabled then
  vim.o.statusline = "%!v:lua.require('bd26.stl." .. config.ui.statusline.theme .. "')()"
  require("bd26.stl.utils").autocmds()
end

if config.ui.tabufline.enabled then
  require "bd26.tabufline.lazyload"
end

-- Command to toggle Dashboard
new_cmd("Dashboard", function()
  if vim.g.dashboard_displayed then
    require("bd26.tabufline").close_buffer(vim.g.dashboard_buf)
  else
    require("bd26.dashboard").open()
  end
end, {})

new_cmd("Bd26Cheatsheet", function()
  if vim.g.nvcheatsheet_displayed then
    vim.cmd "bw"
  else
    require("bd26.cheatsheet." .. config.cheatsheet.theme)()
  end
end, {})

new_cmd("MasonInstallAll", function()
  require("bd26.mason").install_all()
end, {})

vim.schedule(function()
  require "bd26.au"
end)
