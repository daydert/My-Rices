local M = {}

M.colors = {
  bg = "#f6f9ff",
  panel = "#ffffff",
  fg = "#10227a",
  fg_soft = "#4d5f9c",
  blue = "#0a1fa8",
  cyan = "#dffbff",
  cyan_edge = "#59e1e6",
  yellow = "#fff35a",
  yellow_soft = "#fff8c2",
  orange = "#c05d00",
  red = "#c62828",
  magenta = "#7a57b8",
  green = "#007c59",
  line = "#dce7ff",
  line_dark = "#cad4ea",
  white = "#ffffff",
}

local mode_names = {
  n = "NOR",
  i = "INS",
  v = "VIS",
  V = "V-L",
  ["\22"] = "V-B",
  c = "CMD",
  R = "REP",
  t = "TER",
}

local function hi(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

function M.apply()
  local c = M.colors

  hi("Normal", { fg = c.fg, bg = c.bg })
  hi("NormalFloat", { fg = c.fg, bg = c.panel })
  hi("FloatBorder", { fg = c.blue, bg = c.panel })
  hi("FloatTitle", { fg = c.blue, bg = c.yellow, bold = true })
  hi("EndOfBuffer", { fg = c.bg, bg = c.bg })
  hi("LineNr", { fg = c.fg_soft, bg = c.bg })
  hi("CursorLineNr", { fg = c.orange, bg = c.line, bold = true })
  hi("CursorLine", { bg = c.line })
  hi("CursorColumn", { bg = c.line })
  hi("ColorColumn", { bg = c.line })
  hi("SignColumn", { fg = c.blue, bg = c.bg })
  hi("WinSeparator", { fg = c.blue, bg = c.bg })
  hi("VertSplit", { fg = c.blue, bg = c.bg })
  hi("FoldColumn", { fg = c.fg_soft, bg = c.bg })
  hi("TabLine", { fg = c.fg_soft, bg = c.line })
  hi("TabLineFill", { fg = c.fg_soft, bg = c.line })
  hi("TabLineSel", { fg = c.blue, bg = c.yellow, bold = true })
  hi("StatusLine", { fg = c.blue, bg = c.panel, bold = true })
  hi("StatusLineNC", { fg = c.fg_soft, bg = c.line })
  hi("StatusLineAccent", { fg = c.blue, bg = c.yellow, bold = true })
  hi("Visual", { fg = c.blue, bg = c.cyan })
  hi("Search", { fg = c.blue, bg = c.yellow })
  hi("IncSearch", { fg = c.white, bg = c.orange, bold = true })
  hi("CurSearch", { fg = c.white, bg = c.orange, bold = true })
  hi("MatchParen", { fg = c.orange, bg = c.yellow_soft, bold = true })
  hi("Pmenu", { fg = c.fg, bg = c.panel })
  hi("PmenuSel", { fg = c.blue, bg = c.yellow, bold = true })
  hi("PmenuSbar", { bg = c.line })
  hi("PmenuThumb", { bg = c.line_dark })
  hi("Directory", { fg = c.orange, bold = true })
  hi("Title", { fg = c.blue, bold = true })
  hi("NonText", { fg = c.line_dark })
  hi("Whitespace", { fg = c.line_dark })
  hi("SpecialKey", { fg = c.fg_soft })
  hi("Comment", { fg = c.fg_soft, italic = true })
  hi("Todo", { fg = c.red, bg = c.yellow_soft, bold = true })
  hi("Constant", { fg = c.orange })
  hi("String", { fg = c.green })
  hi("Character", { fg = c.green })
  hi("Number", { fg = c.magenta })
  hi("Boolean", { fg = c.magenta, bold = true })
  hi("Float", { fg = c.magenta })
  hi("Identifier", { fg = c.fg })
  hi("Function", { fg = c.blue, bold = true })
  hi("Statement", { fg = c.blue, bold = true })
  hi("Conditional", { fg = c.blue, bold = true })
  hi("Repeat", { fg = c.blue, bold = true })
  hi("Label", { fg = c.orange, bold = true })
  hi("Operator", { fg = c.red })
  hi("Keyword", { fg = c.blue, bold = true })
  hi("Exception", { fg = c.red, bold = true })
  hi("PreProc", { fg = c.orange, bold = true })
  hi("Include", { fg = c.orange, bold = true })
  hi("Define", { fg = c.red, bold = true })
  hi("Macro", { fg = c.red, bold = true })
  hi("PreCondit", { fg = c.orange, bold = true })
  hi("Type", { fg = c.magenta, bold = true })
  hi("StorageClass", { fg = c.magenta, bold = true })
  hi("Structure", { fg = c.magenta, bold = true })
  hi("Typedef", { fg = c.magenta, bold = true })
  hi("Special", { fg = c.orange })
  hi("SpecialComment", { fg = c.orange, italic = true })
  hi("Delimiter", { fg = c.red })
  hi("Error", { fg = c.white, bg = c.red, bold = true })
  hi("WarningMsg", { fg = c.red, bold = true })
  hi("DiagnosticError", { fg = c.red, bold = true })
  hi("DiagnosticWarn", { fg = c.orange, bold = true })
  hi("DiagnosticInfo", { fg = c.blue })
  hi("DiagnosticHint", { fg = c.green })
  hi("DiagnosticVirtualTextError", { fg = c.red, bg = c.yellow_soft })
  hi("DiagnosticVirtualTextWarn", { fg = c.orange, bg = c.yellow_soft })
  hi("DiagnosticVirtualTextInfo", { fg = c.blue, bg = c.cyan })
  hi("DiagnosticVirtualTextHint", { fg = c.green, bg = c.cyan })

  hi("GitSignsAdd", { fg = c.green, bg = c.bg })
  hi("GitSignsChange", { fg = c.orange, bg = c.bg })
  hi("GitSignsDelete", { fg = c.red, bg = c.bg })

  hi("TelescopeNormal", { fg = c.fg, bg = c.panel })
  hi("TelescopeBorder", { fg = c.blue, bg = c.panel })
  hi("TelescopePromptNormal", { fg = c.blue, bg = c.white })
  hi("TelescopePromptBorder", { fg = c.blue, bg = c.white })
  hi("TelescopePromptTitle", { fg = c.blue, bg = c.yellow, bold = true })
  hi("TelescopePreviewTitle", { fg = c.blue, bg = c.cyan, bold = true })
  hi("TelescopeResultsTitle", { fg = c.blue, bg = c.line, bold = true })
  hi("TelescopeSelection", { fg = c.blue, bg = c.cyan })
  hi("TelescopeMatching", { fg = c.orange, bold = true })

  hi("WhichKey", { fg = c.orange, bold = true })
  hi("WhichKeyGroup", { fg = c.blue, bold = true })
  hi("WhichKeyDesc", { fg = c.fg })
  hi("WhichKeyBorder", { fg = c.blue, bg = c.panel })
  hi("WhichKeyNormal", { fg = c.fg, bg = c.panel })
  hi("WhichKeySeparator", { fg = c.fg_soft })

  hi("CmpItemAbbr", { fg = c.fg })
  hi("CmpItemAbbrMatch", { fg = c.orange, bold = true })
  hi("CmpItemAbbrDeprecated", { fg = c.fg_soft, strikethrough = true })
  hi("CmpItemKind", { fg = c.magenta, bold = true })
  hi("CmpItemMenu", { fg = c.fg_soft })

  hi("OilDir", { fg = c.orange, bold = true })
  hi("OilFile", { fg = c.fg })
  hi("OilLink", { fg = c.blue, underline = true })
  hi("OilCopy", { fg = c.green })
  hi("OilMove", { fg = c.orange })
  hi("OilChange", { fg = c.blue })
  hi("OilCreate", { fg = c.green })
  hi("OilDelete", { fg = c.red })

  hi("@comment", { link = "Comment" })
  hi("@string", { link = "String" })
  hi("@string.escape", { fg = c.orange, bold = true })
  hi("@number", { link = "Number" })
  hi("@boolean", { link = "Boolean" })
  hi("@constant", { link = "Constant" })
  hi("@constant.builtin", { fg = c.red, bold = true })
  hi("@variable", { fg = c.fg })
  hi("@variable.builtin", { fg = c.red, italic = true })
  hi("@parameter", { fg = c.fg })
  hi("@function", { link = "Function" })
  hi("@function.builtin", { fg = c.orange, bold = true })
  hi("@method", { link = "Function" })
  hi("@constructor", { fg = c.orange, bold = true })
  hi("@keyword", { link = "Keyword" })
  hi("@keyword.function", { fg = c.red, bold = true })
  hi("@keyword.return", { fg = c.red, bold = true })
  hi("@operator", { link = "Operator" })
  hi("@punctuation", { fg = c.red })
  hi("@punctuation.delimiter", { fg = c.red })
  hi("@punctuation.bracket", { fg = c.blue })
  hi("@type", { link = "Type" })
  hi("@type.builtin", { fg = c.magenta, bold = true })
  hi("@property", { fg = c.orange })
  hi("@field", { fg = c.orange })
  hi("@tag", { fg = c.red, bold = true })
  hi("@tag.attribute", { fg = c.orange })
end

function _G.temple_statusline()
  local mode = mode_names[vim.fn.mode()] or vim.fn.mode()
  local file = vim.fn.expand("%:~:.")

  if file == "" then
    file = "[No Name]"
  end

  local modified = vim.bo.modified and " +" or ""
  local readonly = vim.bo.readonly and " ro" or ""
  local ft = vim.bo.filetype ~= "" and vim.bo.filetype or "text"
  local line_count = vim.api.nvim_buf_line_count(0)

  return table.concat({
    "%#StatusLineAccent#",
    " ",
    mode,
    " ",
    "%#StatusLine#",
    " ",
    file,
    modified,
    readonly,
    " ",
    "%=",
    " ",
    ft,
    " ",
    line_count,
    "L %l:%c ",
  })
end

function M.setup()
  M.apply()
  vim.o.statusline = "%!v:lua.temple_statusline()"

  vim.api.nvim_create_autocmd("ColorScheme", {
    callback = M.apply,
  })

  vim.api.nvim_create_autocmd("User", {
    pattern = "VeryLazy",
    callback = M.apply,
  })
end

return M
