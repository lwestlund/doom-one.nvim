local M = {}

M.palette = {
  bg = "#282c34",
  bg_alt = "#1B2229",
  bg_highlight = "#2e323b",
  fg = "#bbc2cf",
  fg_gutter = "#5B6268",
  gray = "#3f444a",
  base0 = "#1B2229",
  base1 = "#282c34",
  base2 = "#2e323b",
  base3 = "#23272e",
  base4 = "#3f444a",
  base5 = "#5B6268",
  base6 = "#73797e",
  base7 = "#9ca0a4",
  base8 = "#DFDFDF",
  red = "#ff6c6b",
  orange = "#da8548",
  green = "#98be65",
  teal = "#4db5bd",
  yellow = "#ECBE7B",
  blue = "#51afef",
  dark_blue = "#2257A0",
  magenta = "#c678dd",
  violet = "#a9a1e1",
  cyan = "#46D9FF",
  dark_cyan = "#5699AF",
  dark_slate_gray = "#34536C",
  darker_slate_gray = "#2C3946",
}

function M.setup()
  local colors = M.palette

  colors.none = "NONE"

  colors.diff = {
    add = colors.green,
    add_bg = "#002800",
    delete = colors.red,
    delete_bg = "#3f0000",
    change = colors.orange,
  }

  return colors
end

return M
