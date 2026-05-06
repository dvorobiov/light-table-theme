-- Light Table 'default' theme for Neovim
-- Source seed: ../../seed/palette.yaml
-- Install: copy to ~/.config/nvim/colors/lighttable.lua, then `:colorscheme lighttable`.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "lighttable"
vim.opt.background = "dark"
vim.opt.termguicolors = true

-- Palette ------------------------------------------------------------------
local p = {
  bg           = "#202020",
  fg           = "#cccccc",
  cursor       = "#ffffff",
  selection    = "#555555",
  active_line  = "#303030",
  border       = "#666666",
  subtle       = "#3b3f41",
  panel        = "#1a1a1a",
  popup_sel_bg = "#616161",
  popup_sel_fg = "#f4f4f4",

  comment      = "#99aacc",
  string       = "#aadddd",
  number       = "#cccccc",
  keyword      = "#aaeecc",
  builtin      = "#aaeecc",
  attribute    = "#aaeecc",
  fn           = "#aaccff",
  type         = "#aaccff",
  tag          = "#aaccff",
  constant     = "#ccaaff",
  variable     = "#cccccc",
  operator     = "#aaaaaa",
  punctuation  = "#aaaaaa",
  property     = "#aaaaaa",

  err          = "#ff8888",
  err_bg       = "#773333",
  warn         = "#e6d77a",
  info         = "#aaccff",
  hint         = "#aadddd",

  diff_add_fg  = "#aaeecc",
  diff_add_bg  = "#1a3320",
  diff_del_fg  = "#ff8888",
  diff_del_bg  = "#33191a",
  diff_chg_fg  = "#aaccff",
  diff_chg_bg  = "#1a2333",

  rb1 = "#aaaaaa",
  rb2 = "#00ff00",
  rb3 = "#00ff7f",
  rb4 = "#00ffff",
  rb5 = "#836fff",
  rb6 = "#ff00ff",
  rb7 = "#9b30ff",
}

local hi = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- UI -----------------------------------------------------------------------
hi("Normal",         { fg = p.fg, bg = p.bg })
hi("NormalFloat",    { fg = p.fg, bg = p.panel })
hi("FloatBorder",    { fg = p.border, bg = p.panel })
hi("Cursor",         { fg = p.bg, bg = p.cursor })
hi("CursorLine",     { bg = p.active_line })
hi("CursorColumn",   { bg = p.active_line })
hi("ColorColumn",    { bg = p.active_line })
hi("CursorLineNr",   { fg = p.fg })
hi("LineNr",         { fg = p.border })
hi("SignColumn",     { bg = p.bg })
hi("FoldColumn",     { fg = p.border, bg = p.bg })
hi("Folded",         { fg = p.border, bg = p.subtle })
hi("VertSplit",      { fg = p.subtle })
hi("WinSeparator",   { fg = p.subtle })
hi("StatusLine",     { fg = p.fg, bg = p.panel })
hi("StatusLineNC",   { fg = p.border, bg = p.panel })
hi("TabLine",        { fg = p.border, bg = p.panel })
hi("TabLineSel",     { fg = p.fg, bg = p.bg })
hi("TabLineFill",    { bg = p.panel })
hi("WildMenu",       { fg = p.popup_sel_fg, bg = p.popup_sel_bg })
hi("Pmenu",          { fg = p.fg, bg = p.subtle })
hi("PmenuSel",       { fg = p.popup_sel_fg, bg = p.popup_sel_bg })
hi("PmenuSbar",      { bg = p.subtle })
hi("PmenuThumb",     { bg = p.border })
hi("Visual",         { bg = p.selection })
hi("VisualNOS",      { bg = p.selection })
hi("Search",         { fg = "#bffcff", bg = "#13879c" })
hi("IncSearch",      { fg = p.bg, bg = p.fg })
hi("CurSearch",      { fg = p.bg, bg = p.fn })
hi("MatchParen",     { underline = true, sp = "#33ffff" })
hi("NonText",        { fg = "#444444" })
hi("Whitespace",     { fg = "#444444" })
hi("EndOfBuffer",    { fg = p.bg })
hi("Conceal",        { fg = p.border })
hi("Directory",      { fg = p.fn })
hi("Title",          { fg = p.fn, bold = true })
hi("ErrorMsg",       { fg = p.err })
hi("WarningMsg",     { fg = p.warn })
hi("ModeMsg",        { fg = p.fg })
hi("MoreMsg",        { fg = p.keyword })
hi("Question",       { fg = p.keyword })
hi("SpecialKey",     { fg = p.border })

-- Standard syntax groups ---------------------------------------------------
hi("Comment",        { fg = p.comment, italic = true })
hi("Constant",       { fg = p.constant })
hi("String",         { fg = p.string })
hi("Character",      { fg = p.string })
hi("Number",         { fg = p.number })
hi("Float",          { fg = p.number })
hi("Boolean",        { fg = p.constant })
hi("Identifier",     { fg = p.variable })
hi("Function",       { fg = p.fn })
hi("Statement",      { fg = p.keyword })
hi("Conditional",    { fg = p.keyword })
hi("Repeat",         { fg = p.keyword })
hi("Label",          { fg = p.fn })
hi("Operator",       { fg = p.operator })
hi("Keyword",        { fg = p.keyword })
hi("Exception",      { fg = p.keyword })
hi("PreProc",        { fg = p.attribute })
hi("Include",        { fg = p.keyword })
hi("Define",         { fg = p.keyword })
hi("Macro",          { fg = p.attribute })
hi("PreCondit",      { fg = p.attribute })
hi("Type",           { fg = p.type })
hi("StorageClass",   { fg = p.keyword })
hi("Structure",      { fg = p.type })
hi("Typedef",        { fg = p.type })
hi("Special",        { fg = p.constant })
hi("SpecialChar",    { fg = p.constant })
hi("Tag",            { fg = p.tag })
hi("Delimiter",      { fg = p.punctuation })
hi("SpecialComment", { fg = p.comment, italic = true })
hi("Debug",          { fg = p.warn })
hi("Underlined",     { underline = true })
hi("Error",          { fg = p.err, bg = p.err_bg })
hi("Todo",           { fg = p.warn, bold = true })

-- Tree-sitter groups -------------------------------------------------------
hi("@comment",              { link = "Comment" })
hi("@comment.documentation",{ fg = p.comment })
hi("@comment.error",        { fg = p.err })
hi("@comment.warning",      { fg = p.warn })
hi("@comment.todo",         { fg = p.warn, bold = true })
hi("@comment.note",         { fg = p.info })
hi("@string",               { fg = p.string })
hi("@string.escape",        { fg = p.constant })
hi("@string.regex",         { fg = p.string })
hi("@string.special",       { fg = p.constant })
hi("@character",            { fg = p.string })
hi("@number",               { fg = p.number })
hi("@boolean",              { fg = p.constant })
hi("@constant",             { fg = p.constant })
hi("@constant.builtin",     { fg = p.constant })
hi("@constant.macro",       { fg = p.constant })
hi("@variable",             { fg = p.variable })
hi("@variable.builtin",     { fg = p.constant })
hi("@variable.parameter",   { fg = p.variable })
hi("@variable.member",      { fg = p.property })
hi("@function",             { fg = p.fn })
hi("@function.builtin",     { fg = p.fn })
hi("@function.call",        { fg = p.fn })
hi("@function.macro",       { fg = p.attribute })
hi("@function.method",      { fg = p.fn })
hi("@constructor",          { fg = p.fn })
hi("@parameter",            { fg = p.variable })
hi("@field",                { fg = p.property })
hi("@property",             { fg = p.property })
hi("@type",                 { fg = p.type })
hi("@type.builtin",         { fg = p.type })
hi("@type.qualifier",       { fg = p.keyword })
hi("@attribute",            { fg = p.attribute })
hi("@module",               { fg = p.fn })
hi("@namespace",            { fg = p.fn })
hi("@keyword",              { fg = p.keyword })
hi("@keyword.function",     { fg = p.keyword })
hi("@keyword.return",       { fg = p.keyword })
hi("@keyword.operator",     { fg = p.keyword })
hi("@keyword.import",       { fg = p.keyword })
hi("@keyword.exception",    { fg = p.keyword })
hi("@keyword.conditional",  { fg = p.keyword })
hi("@keyword.repeat",       { fg = p.keyword })
hi("@operator",             { fg = p.operator })
hi("@punctuation",          { fg = p.punctuation })
hi("@punctuation.bracket",  { fg = p.punctuation })
hi("@punctuation.delimiter",{ fg = p.punctuation })
hi("@punctuation.special",  { fg = p.attribute })
hi("@tag",                  { fg = p.tag })
hi("@tag.attribute",        { fg = p.attribute })
hi("@tag.delimiter",        { fg = p.punctuation })
hi("@label",                { fg = p.fn })
hi("@symbol",               { fg = p.constant })
hi("@text.literal",         { fg = p.string })
hi("@text.reference",       { fg = p.fn, italic = true })
hi("@text.title",           { fg = p.fn, bold = true })
hi("@text.uri",             { fg = p.string, underline = true })
hi("@text.emphasis",        { fg = p.fn, italic = true })
hi("@text.strong",          { fg = p.fn, bold = true })

-- LSP semantic tokens ------------------------------------------------------
hi("@lsp.type.class",         { link = "@type" })
hi("@lsp.type.decorator",     { link = "@attribute" })
hi("@lsp.type.enum",           { link = "@type" })
hi("@lsp.type.function",       { link = "@function" })
hi("@lsp.type.interface",      { link = "@type" })
hi("@lsp.type.macro",          { link = "@function.macro" })
hi("@lsp.type.method",         { link = "@function.method" })
hi("@lsp.type.namespace",      { link = "@namespace" })
hi("@lsp.type.parameter",      { link = "@parameter" })
hi("@lsp.type.property",       { link = "@property" })
hi("@lsp.type.struct",         { link = "@type" })
hi("@lsp.type.type",           { link = "@type" })
hi("@lsp.type.typeParameter",  { link = "@type" })
hi("@lsp.type.variable",       { link = "@variable" })

-- Diagnostics --------------------------------------------------------------
hi("DiagnosticError",          { fg = p.err })
hi("DiagnosticWarn",           { fg = p.warn })
hi("DiagnosticInfo",           { fg = p.info })
hi("DiagnosticHint",           { fg = p.hint })
hi("DiagnosticUnderlineError", { undercurl = true, sp = p.err })
hi("DiagnosticUnderlineWarn",  { undercurl = true, sp = p.warn })
hi("DiagnosticUnderlineInfo",  { undercurl = true, sp = p.info })
hi("DiagnosticUnderlineHint",  { undercurl = true, sp = p.hint })

-- Diff ---------------------------------------------------------------------
hi("DiffAdd",    { fg = p.diff_add_fg, bg = p.diff_add_bg })
hi("DiffDelete", { fg = p.diff_del_fg, bg = p.diff_del_bg })
hi("DiffChange", { fg = p.diff_chg_fg, bg = p.diff_chg_bg })
hi("DiffText",   { fg = p.diff_chg_fg, bg = p.diff_chg_bg, bold = true })

-- Git signs ----------------------------------------------------------------
hi("GitSignsAdd",    { fg = p.diff_add_fg })
hi("GitSignsChange", { fg = p.diff_chg_fg })
hi("GitSignsDelete", { fg = p.diff_del_fg })

-- Telescope ----------------------------------------------------------------
hi("TelescopeBorder",        { fg = p.border, bg = p.panel })
hi("TelescopePromptBorder",  { fg = p.border, bg = p.panel })
hi("TelescopeResultsBorder", { fg = p.border, bg = p.panel })
hi("TelescopePreviewBorder", { fg = p.border, bg = p.panel })
hi("TelescopeSelection",     { fg = p.popup_sel_fg, bg = p.popup_sel_bg })
hi("TelescopeMatching",      { fg = p.fn, bold = true })

-- Rainbow brackets (rainbow-delimiters.nvim group names are colour-named, so
-- we map the seed depth cycle onto the closest plugin slot)
hi("RainbowDelimiterRed",    { fg = p.rb6 })
hi("RainbowDelimiterYellow", { fg = p.rb3 })
hi("RainbowDelimiterBlue",   { fg = p.rb4 })
hi("RainbowDelimiterOrange", { fg = p.rb7 })
hi("RainbowDelimiterGreen",  { fg = p.rb2 })
hi("RainbowDelimiterViolet", { fg = p.rb5 })
hi("RainbowDelimiterCyan",   { fg = p.rb4 })
