local M = {}

function M.load()
  local config = require("doom-one.config")
  local colors = require("doom-one.colors").setup()
  local theme = require("doom-one.theme").setup(colors, config.options)

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.o.termguicolors = true
  vim.g.colors_name = "doom-one"

  for group, highlights in pairs(theme.highlights) do
    vim.api.nvim_set_hl(0, group, highlights)
  end
end

function M.setup(options)
  require("doom-one.config").setup(options)
end

return M
