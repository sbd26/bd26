pcall(function()
  dofile(vim.g.base2_cache .. "syntax")
  dofile(vim.g.base2_cache .. "treesitter")
end)

return {
  ensure_installed = { "lua", "luadoc", "printf", "vim", "vimdoc", "c", "cpp" },
}
