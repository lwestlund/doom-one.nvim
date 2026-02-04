local c = require("doom-one.colors").setup()

local theme = {
  normal = {
    a = { fg = c.base1, bg = c.blue, gui = "bold" },
    b = { fg = c.fg, bg = c.base4 },
    c = { fg = c.fg, bg = c.base2 },
  },
  insert = {
    a = { fg = c.base1, bg = c.green, gui = "bold" },
    b = { fg = c.fg, bg = c.base4 },
  },
  visual = {
    a = { fg = c.base1, bg = c.magenta, gui = "bold" },
    b = { fg = c.fg, bg = c.base4 },
  },
  replace = {
    a = { fg = c.base1, bg = c.red, gui = "bold" },
    b = { fg = c.fg, bg = c.base4 },
  },
  command = {
    a = { fg = c.base1, bg = c.orange, gui = "bold" },
    b = { fg = c.fg, bg = c.base4 },
  },
  inactive = {
    a = { fg = c.base5, bg = c.base2, gui = "bold" },
    b = { fg = c.base5, bg = c.base2 },
    c = { fg = c.base5, bg = c.base2 },
  },
}

return theme
