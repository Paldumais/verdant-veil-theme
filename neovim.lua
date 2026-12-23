local ansi = {
  "#051914", "#E06C5A", "#AADD66", "#ECEABE",
  "#2E8B73", "#9AB87A", "#63B39B", "#ECEABE",
  "#125B49", "#F28B7A", "#C2EC89", "#FCF6EB",
  "#4CA991", "#B8D49A", "#88CCBA", "#FCF6EB",
}
local bg, red, lime, soft = ansi[1], ansi[2], ansi[3], ansi[4]
local panel, sel, fg = "#003527", ansi[9], ansi[16]
local teal, mint, sage = ansi[13], ansi[15], ansi[14]

local function apply()
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.cmd("highlight clear")
  vim.g.colors_name = "verdant-cream"
  for i, color in ipairs(ansi) do vim.g["terminal_color_" .. (i - 1)] = color end

  local function hi(names, attrs)
    for name in names:gmatch("%S+") do vim.api.nvim_set_hl(0, name, attrs) end
  end

  hi("Normal NormalNC SignColumn FoldColumn", { fg = fg, bg = bg })
  hi("NormalFloat Pmenu StatusLine WinBar TabLine", { fg = fg, bg = panel })
  hi("FloatBorder FloatTitle", { fg = soft, bg = panel })
  hi("FloatShadow FloatShadowThrough", { bg = bg })
  hi("StatusLineNC WinBarNC TabLineFill", { fg = soft, bg = bg })
  hi("CursorLine CursorColumn ColorColumn PmenuSbar", { bg = panel })
  hi("Visual VisualNOS PmenuSel WildMenu QuickFixLine TabLineSel", { fg = fg, bg = sel })
  hi("PmenuThumb", { bg = sel })
  hi("LineNr LineNrAbove LineNrBelow WinSeparator EndOfBuffer", { fg = sel })
  hi("CursorLineNr", { fg = lime, bg = panel, bold = true })
  hi("Cursor lCursor CursorIM TermCursor", { fg = bg, bg = lime })
  hi("Search", { fg = fg, bg = sel })
  hi("CurSearch IncSearch Substitute MatchParen Todo", { fg = bg, bg = soft, bold = true })
  hi("Folded LspInlayHint", { fg = soft, bg = panel })
  hi("NonText Whitespace SpecialKey Conceal Ignore", { fg = teal })
  hi("Title Directory Question MoreMsg ModeMsg", { fg = soft, bold = true })

  hi("Comment @comment", { fg = teal, italic = true })
  hi("String Character @string @character", { fg = lime })
  hi("Keyword Statement PreProc Operator @keyword @operator", { fg = soft })
  hi("Function @function @function.method @lsp.type.function @lsp.type.method", { fg = mint })
  hi("Type StorageClass Structure Typedef @type @constructor", { fg = sage })
  hi("Identifier Delimiter @variable @variable.parameter", { fg = fg })
  hi("Constant Boolean Number Float @constant @number @boolean", { fg = ansi[7] })
  hi("Special @property @variable.member @string.escape", { fg = mint })
  hi("@markup.heading.1.delimiter.vimdoc @markup.heading.2.delimiter.vimdoc", { fg = teal })
  hi("@markup.link.url", { fg = mint, underline = true })
  hi("Error ErrorMsg NvimInternalError Removed GitSignsDelete", { fg = red })
  hi("WarningMsg", { fg = soft })
  hi("OkMsg Added GitSignsAdd", { fg = ansi[11] })
  hi("Changed GitSignsChange", { fg = mint })
  hi("DiffAdd", { fg = ansi[11], bg = panel })
  hi("DiffDelete", { fg = ansi[10], bg = panel })
  hi("DiffChange", { fg = mint, bg = panel })
  hi("DiffText", { fg = fg, bg = sel, bold = true })
  hi("RedrawDebugClear RedrawDebugComposed RedrawDebugRecompose", { fg = fg, bg = sel })
  hi("DiagnosticDeprecated", { fg = soft, strikethrough = true })

  local severity = { Error = red, Warn = soft, Info = mint, Hint = sage, Ok = ansi[11] }
  for kind, color in pairs(severity) do
    hi("Diagnostic" .. kind, { fg = color })
    hi("DiagnosticVirtualText" .. kind, { fg = color, bg = panel })
    hi("DiagnosticUnderline" .. kind, { sp = color, undercurl = true })
  end
  for kind, color in pairs({ Bad = red, Cap = soft, Local = sage, Rare = mint }) do
    hi("Spell" .. kind, { sp = color, undercurl = true })
  end
  hi("SnacksPickerMatch TelescopeMatching CmpItemAbbrMatch", { fg = mint, bold = true })
  hi("SnacksPickerListCursorLine TelescopeSelection NeoTreeCursorLine", { fg = fg, bg = sel })
  vim.api.nvim_exec_autocmds("ColorScheme", { pattern = vim.g.colors_name })
end

local modes = {}
for mode, color in pairs({
  normal = soft, insert = mint, visual = sage, replace = ansi[10],
  command = fg, terminal = mint, inactive = soft,
}) do
  modes[mode] = {
    a = { fg = color, bg = sel, gui = "bold" },
    b = { fg = fg, bg = panel },
    c = { fg = soft, bg = bg },
  }
end

return {
  { "LazyVim/LazyVim", opts = { colorscheme = apply } },
  { "nvim-lualine/lualine.nvim", optional = true, opts = { options = { theme = modes } } },
}
