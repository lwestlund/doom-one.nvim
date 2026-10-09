local M = {}

function M.setup(colors, config)
  local c = colors
  local util = require("doom-one.util")

  local theme = {}

  theme.highlights = {
    -- Editor highlights
    Normal = { fg = c.fg, bg = config.transparent and c.none or c.bg },
    NormalNC = { fg = c.fg, bg = config.transparent and c.none or c.bg },
    CursorLine = { bg = c.base3 },
    CursorColumn = { bg = c.bg_alt },
    ColorColumn = { bg = c.base2 },
    LineNr = { fg = c.base5 },
    CursorLineNr = { fg = c.blue, bold = true },
    VertSplit = { fg = c.base0, bg = c.base0 },
    WinSeparator = { fg = c.base0, bg = c.base0 },
    Folded = { fg = c.base5, bg = c.base1 },
    SignColumn = { bg = config.transparent and c.none or c.bg },
    StatusLine = { fg = c.fg, bg = c.base2 }, -- status line of current window
    StatusLineNC = { fg = c.base5, bg = c.base1 }, -- status lines of not-current windows Note: if this is equal to "StatusLine" Vim will use "^^^" in the status line of the current window.
    WinBar = { fg = c.fg, bg = c.base2 },
    WinBarNC = { fg = c.base5, bg = c.base1 },
    MsgSeparator = { fg = c.base5, bg = c.base1 },
    Pmenu = { fg = c.fg, bg = c.base2 },
    PmenuSel = { bg = c.blue, fg = c.base1 },
    NormalFloat = { fg = c.fg, bg = c.bg },
    FloatBorder = { fg = c.base5, bg = c.bg },
    NonText = { fg = c.base7 },
    MatchParen = { fg = c.orange, bg = c.bg_alt, bold = true },
    Directory = { fg = c.blue },
    Title = { fg = c.magenta, bold = true },

    TabLineSel = { link = "StatusLine" },
    TabLine = { link = "StatusLineNC" },
    TabLineFill = { link = "TabLine" },

    Search = { fg = c.base1, bg = c.yellow },
    IncSearch = { fg = c.base1, bg = c.orange },
    Visual = { bg = c.base4 },
    ErrorMsg = { fg = c.red, bold = true },
    WarningMsg = { fg = c.yellow },
    -- No fg on lines so syntax highlighting shows through
    DiffAdd = { bg = c.diff.add_bg },
    DiffChange = { bg = util.blend(c.blue, c.bg, 0.2) },
    DiffDelete = { fg = util.blend(c.diff.delete, c.diff.delete_bg, 0.35), bg = c.diff.delete_bg },
    DiffText = { fg = c.base8, bg = util.blend(c.blue, c.bg, 0.45) },

    -- Noice
    NoiceCmdlineIcon = { fg = c.blue },
    NoiceCmdlinePopup = { fg = c.fg },
    NoiceCmdlinePopupBorder = { fg = c.base5 },
    NoiceConfirmBorder = { fg = c.blue, bg = c.base2 },
    NoiceCursor = { fg = c.base1, bg = c.fg },
    NoicePopup = { fg = c.fg },
    NoicePopupBorder = { fg = c.base5, bg = c.bg },
    NoicePopupMenu = { fg = c.fg, bg = c.base2 },
    NoicePopupMenuBorder = { fg = c.base5, bg = c.base2 },
    NoicePopupMenuMatch = { fg = c.blue, bold = true },
    NoicePopupMenuSelected = { fg = c.base1, bg = c.blue },
    NoiceScrollbar = { bg = c.base2 },
    NoiceScrollbarThumb = { bg = c.base5 },
    NoiceSplit = { bg = c.base2 },
    NoiceSplitBorder = { fg = c.base5, bg = c.base2 },
    NoiceVirtualText = { fg = c.base5 },

    -- Blink
    BlinkCmpMenu = { fg = c.fg, bg = c.base2 },
    BlinkCmpMenuBorder = { fg = c.base5, bg = c.base2 },
    BlinkCmpMenuSelection = { fg = c.base1, bg = c.blue, bold = true },
    BlinkCmpScrollBarThumb = { bg = c.base5 },
    BlinkCmpScrollBarGutter = { bg = c.base2 },
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelMatch = { fg = c.blue, bold = true },
    BlinkCmpKind = { fg = c.violet },
    BlinkCmpDescription = { fg = c.base5 },

    -- WhichKey
    WhichKey = { fg = c.blue },
    WhichKeyGroup = { fg = c.magenta },
    WhichKeyDesc = { fg = c.fg },
    WhichKeySeperator = { fg = c.base5 },
    WhichKeyFloat = { bg = c.bg },

    -- Illuminate
    IlluminatedWordText = { link = "LspReferenceText" },
    IlluminatedWordRead = { link = "LspReferenceRead" },
    IlluminatedWordWrite = { link = "LspReferenceWrite" },

    -- Syntax highlights
    Comment = { fg = c.base5, italic = config.styles.comments.italic },
    Constant = { fg = c.violet },
    String = { fg = c.green },
    Character = { fg = c.green },
    Number = { fg = c.orange },
    Boolean = { fg = c.orange },
    Float = { fg = c.orange },
    Identifier = { fg = c.magenta },
    Function = { fg = c.magenta },
    Statement = { fg = c.blue },
    Conditional = { fg = c.blue },
    Repeat = { fg = c.blue },
    Label = { fg = c.blue },
    Operator = { fg = c.blue },
    Keyword = { fg = c.blue, italic = config.styles.keywords.italic },
    Exception = { fg = c.blue },
    PreProc = { fg = c.violet },
    Type = { fg = c.yellow },
    Special = { fg = c.blue },
    Underlined = { underline = true },
    Bold = { bold = true },
    Italic = { italic = true },
    Error = { fg = c.red },
    Todo = { fg = c.magenta, bold = true },

    -- TreeSitter
    ["@comment"] = { link = "Comment" },
    ["@none"] = { bg = c.none, fg = c.none },
    ["@preproc"] = { link = "PreProc" },
    ["@define"] = { link = "PreProc" },
    ["@operator"] = { link = "Operator" },
    ["@punctuation.delimiter"] = { fg = c.blue },
    ["@punctuation.bracket"] = { fg = c.fg },
    ["@punctuation.special"] = { fg = c.blue },
    ["@string"] = { link = "String" },
    ["@string.regex"] = { link = "String" },
    ["@string.escape"] = { link = "Special" },
    ["@string.special"] = { link = "Special" },
    ["@character"] = { link = "Character" },
    ["@character.special"] = { link = "Special" },
    ["@boolean"] = { link = "Boolean" },
    ["@number"] = { link = "Number" },
    ["@float"] = { link = "Float" },
    ["@function"] = { link = "Function" },
    ["@function.builtin"] = { link = "Function" },
    ["@function.call"] = { link = "Function" },
    ["@function.macro"] = { link = "Function" },
    ["@method"] = { link = "Function" },
    ["@field"] = { fg = c.violet },
    ["@property"] = { fg = c.violet },
    ["@constructor"] = { fg = c.yellow },
    ["@conditional"] = { link = "Conditional" },
    ["@repeat"] = { link = "Repeat" },
    ["@label"] = { link = "Label" },
    ["@keyword"] = { link = "Keyword" },
    ["@keyword.function"] = { link = "Keyword" },
    ["@keyword.operator"] = { link = "Operator" },
    ["@exception"] = { link = "Exception" },
    ["@variable"] = { fg = c.fg },
    ["@variable.builtin"] = { fg = c.orange },
    ["@type"] = { link = "Type" },
    ["@type.definition"] = { link = "Type" },
    ["@type.qualifier"] = { link = "Type" },
    ["@structure"] = { link = "Structure" },
    ["@include"] = { link = "Include" },
    ["@parameter"] = { fg = c.violet },
    ["@text.literal"] = { link = "Comment" },
    ["@text.reference"] = { link = "Identifier" },
    ["@text.title"] = { link = "Title" },
    ["@text.uri"] = { link = "Underlined" },
    ["@text.underline"] = { link = "Underlined" },
    ["@text.todo"] = { link = "Todo" },
    ["@tag"] = { fg = c.blue },
    ["@tag.attribute"] = { fg = c.violet },
    ["@tag.delimiter"] = { fg = c.blue },

    -- LSP
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.cyan },
    DiagnosticUnderlineError = { sp = c.red, underline = true },
    DiagnosticUnderlineWarn = { sp = c.yellow, underline = true },
    DiagnosticUnderlineInfo = { sp = c.blue, underline = true },
    DiagnosticUnderlineHint = { sp = c.cyan, underline = true },
    LspReferenceText = { bg = c.base2 },
    LspReferenceRead = { fg = c.fg, bg = c.dark_slate_gray },
    LspReferenceWrite = { fg = c.fg, bg = c.dark_slate_gray },
    LspInfoBorder = { fg = c.base5 },

    -- Gitsigns
    GitSignsAdd = { fg = c.diff.add },
    GitSignsDelete = { fg = c.diff.delete },
    GitSignsChange = { fg = c.diff.change },
    GitSignsAddLn = { fg = c.diff.add },
    GitSignsDeleteLn = { fg = c.diff.delete },
    GitSignsChangeLn = { fg = c.diff.change },

    -- Neogit
    NeogitHunkHeaderCursor = { fg = c.bg, bg = c.violet, bold = true }, -- Hunk header with cursor on it
    NeogitHunkHeaderHighlight = { link = "NeogitHunkHeaderCursor" }, -- Hunk header that's selected
    NeogitHunkHeader = { fg = c.bg, bg = util.darken(c.violet, 0.4) }, -- Other hunk headers
    --
    NeogitDiffAddHighlight = { fg = c.fg, bg = c.diff.add_bg }, -- Selected hunk that's an addition
    NeogitDiffDeleteHighlight = { fg = c.fg, bg = c.diff.delete_bg }, -- Selected hunk that's a deletion
    -- Not selected hunk
    NeogitDiffAdd = { fg = util.darken(c.fg, 0.2), bg = c.diff.add_bg },
    NeogitDiffDelete = { fg = util.darken(c.fg, 0.2), bg = c.diff.delete_bg },
    -- Word diff: muted mid-tone bg, bright fg
    NeogitDiffAddInline = { fg = c.base8, bg = util.blend(c.diff.add, c.diff.add_bg, 0.35) },
    NeogitDiffDeleteInline = { fg = c.base8, bg = util.blend(c.diff.delete, c.diff.delete_bg, 0.35) },
    -- Current cursor line
    NeogitDiffAddCursor = { link = "NeogitDiffAddHighlight" },
    NeogitDiffDeleteCursor = { link = "NeogitDiffDeleteHighlight" },
    --
    NeogitDiffContextCursor = { link = "NeogitCursorLine" },
    NeogitDiffContextHighlight = { bg = c.bg },
    NeogitDiffContext = { bg = c.bg_alt },
    NeogitNotificationInfo = { fg = c.blue },
    NeogitNotificationWarning = { fg = c.yellow },
    NeogitNotificationError = { fg = c.red },
    -- Status sections
    NeogitSectionHeader = { fg = c.blue, bold = true },
    -- Commit view
    NeogitCommitViewHeader = { fg = c.fg, bold = true },
    NeogitCommitViewDescription = { fg = c.fg },

    -- Snacks
    SnacksDashboardHeader = { fg = c.blue },
    SnacksDashboardDesc = { fg = c.cyan },
    SnacksDashboardIcon = { fg = c.magenta },
    SnacksDashboardKey = { fg = c.orange },
    SnacksDashboardFooter = { fg = c.base7 },
    SnacksNotifierInfo = { fg = c.blue },
    SnacksNotifierWarn = { fg = c.yellow },
    SnacksNotifierError = { fg = c.red },
    SnacksNotifierDebug = { fg = c.gray },
    SnacksNotifierTrace = { fg = c.violet },

    SnacksPickerBorder = { fg = c.base5 },
    SnacksPickerDir = { fg = c.base7 },
    SnacksPickerInput = { fg = c.fg },
    SnacksPickerList = { fg = c.fg },
    SnacksPickerMatch = { fg = c.blue, bg = c.darker_slate_gray },
    SnacksPickerPreview = { fg = c.fg },

    -- Trouble
    TroubleNormal = { fg = c.fg, bg = config.transparent and c.none or c.bg },
    TroubleCount = { fg = c.magenta, bold = true },
    TroubleText = { fg = c.fg },
  }

  return theme
end

return M
