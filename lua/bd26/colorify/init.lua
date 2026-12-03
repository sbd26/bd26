local M = {}
local api = vim.api

local state = require "bd26.colorify.state"
state.ns = api.nvim_create_namespace "Colorify"

M.attach = require "bd26.colorify.attach"

M.run = function()
  if vim.lsp.document_color then
    vim.lsp.document_color.enable(false)
  end

  api.nvim_create_autocmd({
    "TextChanged",
    "TextChangedI",
    "TextChangedP",
    "VimResized",
    "LspAttach",
    "WinScrolled",
    "BufEnter",
  }, {
    callback = function(args)
      if vim.bo[args.buf].bl then
        M.attach(args.buf, args.event)
      end
    end,
  })
end

return M
