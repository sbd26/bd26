local M = {}

---@param tb Base2Integrations[]
M.load = function(tb)
  for _, v in ipairs(tb) do
    dofile(vim.g.base2_cache .. v)
  end
end

return M
