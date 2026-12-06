-- Seeing if this works or not 
-- Mulled Wine colorscheme

vim.o.termguicolors = true
vim.o.background = "dark"

local c = {
    bg       = "#191013",
    fg       = "#d9c5bd",

    red      = "#9e4657",
    rose     = "#c96878",
    sage     = "#829477",
    amber    = "#c49a70",
    blue     = "#7889a9",
    mauve    = "#a46d85",
    teal     = "#729b94",

    muted    = "#62404a",
    bright   = "#f0e2d9",

    bright_sage = "#a5b58e",
    bright_amber = "#e1b783",
    bright_blue = "#9baac9",
    bright_mauve = "#c38da5",
    bright_teal = "#94b9b0",
}

vim.cmd("highlight clear")

if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
end

vim.g.colors_name = "mulled-wine"

local groups = {
    -- Editor
    Normal          = { fg = c.fg, bg = "NONE" },
    NormalFloat     = { fg = c.fg, bg = c.bg },
    FloatBorder     = { fg = c.muted, bg = c.bg },
    Cursor          = { fg = c.bg, bg = c.rose },
    CursorLine      = { bg = c.bg },
    CursorLineNr    = { fg = c.rose, bold = true },
    LineNr          = { fg = c.muted },
    SignColumn      = { fg = c.muted, bg = "NONE" },
    Visual          = { bg = c.muted },
    Search          = { fg = c.bg, bg = c.amber },
    IncSearch       = { fg = c.bg, bg = c.rose },
    MatchParen      = { fg = c.bright, bg = c.muted, bold = true },

    -- Menus
    Pmenu           = { fg = c.fg, bg = c.bg },
    PmenuSel        = { fg = c.bright, bg = c.muted },
    PmenuSbar       = { bg = c.muted },
    PmenuThumb      = { bg = c.rose },

    -- UI
    StatusLine      = { fg = c.fg, bg = c.bg },
    StatusLineNC    = { fg = c.muted, bg = c.bg },
    WinSeparator    = { fg = c.muted },
    VertSplit       = { fg = c.muted },
    Directory       = { fg = c.blue },
    Title           = { fg = c.rose, bold = true },

    -- Syntax
    Comment         = { fg = c.muted, italic = true },
    String          = { fg = c.sage },
    Character       = { fg = c.sage },
    Number          = { fg = c.amber },
    Boolean         = { fg = c.amber },
    Constant        = { fg = c.amber },
    Identifier      = { fg = c.fg },
    Function        = { fg = c.rose },
    Statement       = { fg = c.mauve },
    Conditional     = { fg = c.red },
    Repeat          = { fg = c.red },
    Keyword         = { fg = c.red },
    Operator        = { fg = c.rose },
    Type            = { fg = c.teal },
    StorageClass    = { fg = c.mauve },
    Structure       = { fg = c.teal },
    PreProc         = { fg = c.mauve },
    Include         = { fg = c.red },
    Special         = { fg = c.bright_amber },
    Todo            = { fg = c.bg, bg = c.rose, bold = true },
    Error           = { fg = c.rose, bold = true },

    -- Diagnostics
    DiagnosticError = { fg = c.rose },
    DiagnosticWarn  = { fg = c.amber },
    DiagnosticInfo  = { fg = c.blue },
    DiagnosticHint  = { fg = c.teal },

    -- Diff
    DiffAdd         = { fg = c.sage },
    DiffChange      = { fg = c.blue },
    DiffDelete      = { fg = c.red },
    DiffText        = { fg = c.bright, bg = c.muted },

    -- Folding
    Folded          = { fg = c.muted, bg = c.bg },
    FoldColumn      = { fg = c.muted },
}

for group, opts in pairs(groups) do
    vim.api.nvim_set_hl(0, group, opts)
end

-- Treesitter
local treesitter = {
    ["@variable"]         = { fg = c.fg },
    ["@function"]         = { fg = c.rose },
    ["@function.call"]    = { fg = c.rose },
    ["@keyword"]          = { fg = c.red },
    ["@keyword.function"] = { fg = c.red },
    ["@string"]           = { fg = c.sage },
    ["@number"]           = { fg = c.amber },
    ["@constant"]         = { fg = c.amber },
    ["@type"]             = { fg = c.teal },
    ["@property"]         = { fg = c.blue },
    ["@comment"]          = { fg = c.muted, italic = true },
    ["@operator"]         = { fg = c.rose },
    ["@punctuation"]      = { fg = c.fg },
}

for group, opts in pairs(treesitter) do
    vim.api.nvim_set_hl(0, group, opts)
end
