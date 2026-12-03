local colors = require("base2").get_theme_tb "base_30"

local opts = require("bd26.config").base2

if opts.transparency then
  return {}
end

return {
  SagaBorder = {
    bg = colors.darker_black,
  },
  SagaNormal = {
    bg = colors.darker_black,
  },
}
