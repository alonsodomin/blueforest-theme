-- The BlueForest theme for Neovim: the groups both variants share.
--
-- A port of BlueForest by mathias[at]decodified[dot]com, published at
-- <https://github.com/sirthias/BlueForest> under the CC BY 3.0 licence, and
-- distributed here under the CC BY 4.0 licence. See NOTICE.md.
--
-- The two variants of the theme differ only in their palette, their name and
-- the mode of the editor, so every highlight group is written down once here,
-- as a function of the palette, and each variant carries its own palette.
local M = {}

local function groups(palette)
  return {
    ColorColumn = { bg = palette.bg_input },
    Normal = { fg = palette.fg, bg = palette.bg },
    NormalNC = { fg = palette.fg, bg = palette.bg },
    NormalFloat = { fg = palette.fg, bg = palette.bg },
    FloatBorder = { fg = palette.accent_light, bg = palette.bg },
    FloatTitle = { fg = palette.accent, bg = palette.bg },
    Pmenu = { fg = palette.fg, bg = palette.bg_input },
    PmenuSel = { fg = palette.fg, bg = palette.bg_sel },
    PmenuSbar = { bg = palette.bg },
    PmenuThumb = { bg = palette.bg_sel },
    PmenuMatch = { fg = palette.accent, bg = palette.bg_input },
    PmenuMatchSel = { fg = palette.accent, bg = palette.bg_sel },

    Comment = { fg = palette.comment, italic = true },
    Constant = { fg = palette.identifier },
    String = { fg = palette.string },
    Character = { fg = palette.string },
    Number = { fg = palette.number },
    Boolean = { fg = palette.accent, bold = true },
    Float = { fg = palette.number },

    Identifier = { fg = palette.identifier, bold = true },
    Variable = { fg = palette.variable },
    Function = { fg = palette.function_blue },

    Statement = { fg = palette.accent, bold = true },
    Conditional = { fg = palette.accent, bold = true },
    Repeat = { fg = palette.accent, bold = true },
    Label = { fg = palette.accent, bold = true },
    Keyword = { fg = palette.accent, bold = true },
    Exception = { fg = palette.accent, bold = true },

    Operator = { fg = palette.operator },
    OperatorSymbol = { fg = palette.operator },

    PreProc = { fg = palette.accent, bold = true },
    Include = { fg = palette.accent, bold = true },
    Define = { fg = palette.accent, bold = true },
    Macro = { fg = palette.library },
    PreCondit = { fg = palette.accent, bold = true },

    Type = { fg = palette.type },
    StorageClass = { fg = palette.accent, bold = true },
    Structure = { fg = palette.type },
    Typedef = { fg = palette.type },

    Special = { fg = palette.special },
    SpecialChar = { fg = palette.special },
    Tag = { fg = palette.tag },
    Delimiter = { fg = palette.parameter },
    SpecialComment = { fg = palette.comment, italic = true },
    Debug = { fg = palette.operator },

    Underlined = { fg = palette.accent_light, underline = true },
    Ignore = { fg = palette.bg_border },
    Error = { fg = palette.number },
    Todo = { fg = palette.bg, bg = palette.operator },

    Title = { fg = palette.accent, bold = true },
    Directory = { fg = palette.accent_light },
    MatchParen = { fg = palette.operator, bg = palette.bg_hover },
    Conceal = { fg = palette.comment },
    NonText = { fg = palette.bg_sel },
    SnacksPickerPathHidden = { fg = palette.comment, italic = true },
    SnacksPickerPathIgnored = { fg = palette.comment, italic = true },
    SnacksPickerGitStatusUntracked = { fg = palette.string },
    SnacksPickerGitStatusAdded = { fg = palette.string },
    SnacksPickerGitStatusStaged = { fg = palette.accent_light },
    SnacksPickerGitStatusModified = { fg = palette.operator },
    SnacksPickerGitStatusRenamed = { fg = palette.accent_light },
    SnacksPickerGitStatusCopied = { fg = palette.accent_light },
    SnacksPickerGitStatusDeleted = { fg = palette.number },
    SnacksPickerGitStatusUnmerged = { fg = palette.number },
    SnacksPickerGitStatusIgnored = { fg = palette.bg_sel, italic = true },
    SpecialKey = { fg = palette.bg_sel },
    Whitespace = { fg = palette.bg_input },
    EndOfBuffer = { fg = palette.bg },

    LineNr = { fg = palette.bg_sel },
    CursorLineNr = { fg = palette.accent, bold = true },
    CursorLine = { bg = palette.bg_input },
    CursorColumn = { bg = palette.bg_input },
    Cursor = { fg = palette.bg, bg = palette.fg },
    lCursor = { fg = palette.bg, bg = palette.fg },
    iCursor = { fg = palette.bg, bg = palette.operator },
    vCursor = { fg = palette.bg, bg = palette.operator },
    TermCursor = { fg = palette.bg, bg = palette.fg },

    Visual = { bg = palette.bg_sel },
    VisualNOS = { bg = palette.bg_sel },
    Search = { fg = palette.bg, bg = palette.operator },
    CurSearch = { fg = palette.bg, bg = palette.accent },
    IncSearch = { fg = palette.bg, bg = palette.accent },
    Substitute = { fg = palette.bg, bg = palette.number },
    QuickFixLine = { bg = palette.bg_sel },
    ModeMsg = { fg = palette.fg },
    MsgArea = { fg = palette.fg },
    MsgSeparator = { fg = palette.bg_border },

    WarningMsg = { fg = palette.operator },
    ErrorMsg = { fg = palette.number },
    MoreMsg = { fg = palette.string },
    Question = { fg = palette.identifier },

    StatusLine = { fg = palette.fg, bg = palette.status },
    StatusLineNC = { fg = palette.fg, bg = palette.status_nofolder },
    StatusLineTerm = { fg = palette.fg, bg = palette.status },
    StatusLineTermNC = { fg = palette.fg, bg = palette.status_nofolder },

    TabLine = { fg = palette.fg, bg = palette.bg_dark },
    TabLineSel = { fg = palette.fg, bg = palette.bg },
    TabLineFill = { bg = palette.bg_light },

    WinSeparator = { fg = palette.bg_border, bg = palette.bg },
    VertSplit = { fg = palette.bg_border },
    SignColumn = { fg = palette.bg_sel, bg = palette.bg },
    Folded = { fg = palette.accent_light, bg = palette.bg_input },
    FoldColumn = { fg = palette.bg_sel, bg = palette.bg },

    SpellBad = { sp = palette.number, undercurl = true },
    SpellCap = { sp = palette.operator, undercurl = true },
    SpellRare = { sp = palette.accent, undercurl = true },
    SpellLocal = { sp = palette.string, undercurl = true },

    DiffAdd = { fg = palette.diff_add },
    DiffDelete = { fg = palette.diff_del },
    DiffChange = { fg = palette.diff_chg },
    DiffText = { bg = palette.bg_sel },

    HoverBorder = { fg = palette.accent_light, bg = palette.bg },
    TabLineExpr = { fg = palette.operator },
    RedrawDebugNormal = { bg = palette.bg_sel },
    helpHypertextJump = { fg = palette.accent_light, underline = true },
    helpSpecial = { fg = palette.operator },
    helpNote = { fg = palette.accent },

    WinBar = { fg = palette.fg, bg = palette.bg_light },
    WinBarNC = { fg = palette.fg, bg = palette.bg_light },
    NC = { fg = palette.fg, bg = palette.bg_dark },
  }
end

local function treesitter(palette)
  return {
    ["@comment"] = { fg = palette.comment, italic = true },
    ["@comment.error"] = { fg = palette.number, bold = true },
    ["@comment.warning"] = { fg = palette.operator, bold = true },
    ["@comment.todo"] = { fg = palette.operator, bold = true },
    ["@comment.note"] = { fg = palette.string, bold = true },

    ["@string"] = { fg = palette.string },
    ["@string.escape"] = { fg = palette.library },
    ["@string.regexp"] = { fg = palette.string },
    ["@string.special"] = { fg = palette.library },
    ["@string.special.symbol"] = { fg = palette.identifier },
    ["@string.special.url"] = { fg = palette.accent_light, underline = true },
    ["@character"] = { fg = palette.string },
    ["@character.special"] = { fg = palette.library },

    ["@number"] = { fg = palette.number },
    ["@number.float"] = { fg = palette.number },
    ["@boolean"] = { fg = palette.accent, bold = true },

    ["@variable"] = { fg = palette.variable },
    ["@variable.member"] = { fg = palette.variable },
    ["@variable.builtin"] = { fg = palette.accent_light, bold = true },
    ["@variable.parameter"] = { fg = palette.parameter },
    ["@variable.parameter.reference"] = { fg = palette.parameter },
    ["@variable.param"] = { fg = palette.parameter },

    ["@punctuation"] = { fg = palette.parameter },
    ["@punctuation.bracket"] = { fg = palette.parameter },
    ["@punctuation.delimiter"] = { fg = palette.parameter },
    ["@punctuation.special"] = { fg = palette.library, bold = true },

    ["@operator"] = { fg = palette.operator },

    ["@keyword"] = { fg = palette.accent, bold = true },
    ["@keyword.coroutine"] = { fg = palette.accent, bold = true },
    ["@keyword.conditional"] = { fg = palette.accent, bold = true },
    ["@keyword.conditional.ternary"] = { fg = palette.operator },
    ["@keyword.repeat"] = { fg = palette.accent, bold = true },
    ["@keyword.debug"] = { fg = palette.operator },
    ["@keyword.directive"] = { fg = palette.accent, bold = true },
    ["@keyword.directive.define"] = { fg = palette.accent, bold = true },
    ["@keyword.exception"] = { fg = palette.accent, bold = true },
    ["@keyword.function"] = { fg = palette.accent, bold = true },
    ["@keyword.import"] = { fg = palette.accent, bold = true },
    ["@keyword.operator"] = { fg = palette.operator },
    ["@keyword.return"] = { fg = palette.accent, bold = true },
    ["@keyword.storage"] = { fg = palette.accent, bold = true },
    ["@keyword.type"] = { fg = palette.accent, bold = true },

    ["@type"] = { fg = palette.type },
    ["@type.builtin"] = { fg = palette.type, italic = true },
    ["@type.qualifier"] = { fg = palette.accent, bold = true },
    ["@type.definition"] = { fg = palette.type },

    ["@class"] = { fg = palette.accent_light },
    ["@constructor"] = { fg = palette.accent_light },

    ["@function"] = { fg = palette.function_blue },
    ["@function.builtin"] = { fg = palette.library, italic = true },
    ["@function.call"] = { fg = palette.function_blue },
    ["@function.macro"] = { fg = palette.library, italic = true },
    ["@function.method"] = { fg = palette.function_blue },
    ["@function.method.call"] = { fg = palette.function_blue },

    ["@method"] = { fg = palette.function_blue },
    ["@method.call"] = { fg = palette.function_blue },

    ["@constant"] = { fg = palette.identifier },
    ["@constant.builtin"] = { fg = palette.library },
    ["@constant.character.escape"] = { fg = palette.library },
    ["@constant.macro"] = { fg = palette.identifier },

    ["@module"] = { fg = palette.accent_light, italic = true },
    ["@namespace"] = { fg = palette.accent_light, italic = true },

    ["@label"] = { fg = palette.accent, bold = true },

    ["@field"] = { fg = palette.variable },
    ["@property"] = { fg = palette.variable },
    ["@attribute"] = { fg = palette.attribute },
    ["@variable.enum"] = { fg = palette.identifier },
    ["@constant.enum"] = { fg = palette.identifier },

    ["@tag"] = { fg = palette.tag },
    ["@tag.attribute"] = { fg = palette.attribute },
    ["@tag.delimiter"] = { fg = palette.parameter },
    ["@tag.error"] = { fg = palette.number },

    ["@parameter"] = { fg = palette.parameter },
    ["@parameter.reference"] = { fg = palette.parameter },
    ["@argument"] = { fg = palette.parameter },

    ["@preproc"] = { fg = palette.accent, bold = true },
    ["@define"] = { fg = palette.accent, bold = true },
    ["@include"] = { fg = palette.accent, bold = true },

    ["@storageclass"] = { fg = palette.accent, bold = true },
    ["@storageclass.lifetime"] = { fg = palette.type },
    ["@type.cast"] = { fg = palette.type },
    ["@conditional"] = { fg = palette.accent, bold = true },
    ["@repeat"] = { fg = palette.accent, bold = true },
    ["@exception"] = { fg = palette.accent, bold = true },
    ["@debug"] = { fg = palette.operator },
    ["@import"] = { fg = palette.accent, bold = true },

    ["@text"] = { fg = palette.fg },
    ["@text.strong"] = { fg = palette.identifier, bold = true },
    ["@text.emphasis"] = { fg = palette.identifier, italic = true },
    ["@text.underline"] = { fg = palette.fg, underline = true },
    ["@text.strike"] = { fg = palette.fg, strikethrough = true },
    ["@text.literal"] = { fg = palette.library },
    ["@text.regexp"] = { fg = palette.string },
    ["@text.uri"] = { fg = palette.accent_light, underline = true },
    ["@text.math"] = { fg = palette.operator },
    ["@text.environment"] = { fg = palette.library, italic = true },
    ["@text.environment.name"] = { fg = palette.accent_light, italic = true },
    ["@text.note"] = { fg = palette.string },
    ["@text.warning"] = { fg = palette.operator },
    ["@text.danger"] = { fg = palette.number },
    ["@text.todo"] = { fg = palette.operator, bold = true },
    ["@text.quote"] = { fg = palette.string },
    ["@text.title"] = { fg = palette.accent, bold = true },
    ["@text.title.1"] = { fg = palette.accent, bold = true },
    ["@text.title.2"] = { fg = palette.accent, bold = true },
    ["@text.title.3"] = { fg = palette.accent, bold = true },
    ["@text.title.4"] = { fg = palette.accent, bold = true },
    ["@text.title.5"] = { fg = palette.accent, bold = true },
    ["@text.title.6"] = { fg = palette.accent, bold = true },
    ["@text.comment"] = { fg = palette.comment, italic = true },
    ["@text.markup"] = { fg = palette.misc },

    ["@diff.plus"] = { fg = palette.diff_add },
    ["@diff.minus"] = { fg = palette.diff_del },
    ["@diff.delta"] = { fg = palette.diff_chg },

    ["@inherited"] = { bg = palette.bg_sel },
  }
end

local function diagnostics(palette)
  return {
    DiagnosticError = { fg = palette.number },
    DiagnosticWarn = { fg = palette.operator },
    DiagnosticInfo = { fg = palette.accent },
    DiagnosticHint = { fg = palette.accent_light },
    DiagnosticOk = { fg = palette.string },
    DiagnosticTextError = { fg = palette.number, sp = palette.number, undercurl = true },
    DiagnosticTextWarn = { fg = palette.operator, sp = palette.operator, undercurl = true },
    DiagnosticTextInfo = { fg = palette.accent, sp = palette.accent, undercurl = true },
    DiagnosticTextHint = { fg = palette.accent_light, sp = palette.accent_light, undercurl = true },
    DiagnosticUnderlineError = { sp = palette.number, undercurl = true },
    DiagnosticUnderlineWarn = { sp = palette.operator, undercurl = true },
    DiagnosticUnderlineInfo = { sp = palette.accent, undercurl = true },
    DiagnosticUnderlineHint = { sp = palette.accent_light, undercurl = true },
    DiagnosticVirtualTextError = { fg = palette.number, bg = palette.bg_input },
    DiagnosticVirtualTextWarn = { fg = palette.operator, bg = palette.bg_input },
    DiagnosticVirtualTextInfo = { fg = palette.accent, bg = palette.bg_input },
    DiagnosticVirtualTextHint = { fg = palette.accent_light, bg = palette.bg_input },
    DiagnosticSignError = { fg = palette.number, bg = palette.bg },
    DiagnosticSignWarn = { fg = palette.operator, bg = palette.bg },
    DiagnosticSignInfo = { fg = palette.accent, bg = palette.bg },
    DiagnosticSignHint = { fg = palette.accent_light, bg = palette.bg },
    DiagnosticFloatingError = { fg = palette.number, bg = palette.bg },
    DiagnosticFloatingWarn = { fg = palette.operator, bg = palette.bg },
    DiagnosticFloatingInfo = { fg = palette.accent, bg = palette.bg },
    DiagnosticFloatingHint = { fg = palette.accent_light, bg = palette.bg },
    DiagnosticDeprecated = { fg = palette.number, strikethrough = true },
    DiagnosticUnnecessary = { fg = palette.bg_sel },
    LspReferenceText = { bg = palette.bg_sel },
    LspReferenceRead = { bg = palette.bg_sel },
    LspReferenceWrite = { bg = palette.bg_sel },
    LspSignatureActiveParameter = { fg = palette.operator, bold = true },
    LspInlayHint = { fg = palette.bg_sel, bg = palette.bg },
    LspCodeLens = { fg = palette.bg_sel, bg = palette.bg },
    LspCodeLensSeparator = { link = "LspCodeLens" },
  }
end

local function git(palette)
  return {
    GitSignsAdd = { fg = palette.diff_add, bg = palette.bg },
    GitSignsChange = { fg = palette.diff_chg, bg = palette.bg },
    GitSignsDelete = { fg = palette.diff_del, bg = palette.bg },
    GitSignsAddLn = { fg = palette.diff_add, bg = palette.bg },
    GitSignsChangeLn = { fg = palette.diff_chg, bg = palette.bg },
    GitSignsDeleteLn = { fg = palette.diff_del, bg = palette.bg },
    GitSignsAddNr = { fg = palette.diff_add, bg = palette.bg },
    GitSignsChangeNr = { fg = palette.diff_chg, bg = palette.bg },
    GitSignsDeleteNr = { fg = palette.diff_del, bg = palette.bg },
    diffAdded = { fg = palette.diff_add },
    diffRemoved = { fg = palette.diff_del },
    diffChanged = { fg = palette.diff_chg },
    diffOldFile = { fg = palette.operator, italic = true },
    diffNewFile = { fg = palette.string, italic = true },
    diffFile = { fg = palette.accent },
    diffLine = { fg = palette.accent_light },
    diffIndexLine = { fg = palette.accent_light },
    diffSubname = { fg = palette.parameter },
  }
end

-- bufferline shades Normal to derive the background of each of its states;
-- mirror its formula so a themed marker cannot repaint the tab around it.
local function shade(hex, percent)
  local r, g, b = hex:match("^#(%x%x)(%x%x)(%x%x)$")
  local function scale(value)
    return math.min(255, math.floor(tonumber(value, 16) * (100 + percent) / 100))
  end
  return ("#%02x%02x%02x"):format(scale(r), scale(g), scale(b))
end

local function plugins(palette, background)
  -- The bright mode shades less, because darkening an already light background
  -- reads as dirt instead of depth.
  local bg_inactive = shade(palette.bg, background == "light" and -12 or -25)
  local bg_visible = shade(palette.bg, -8)

  return {
    LazyNormal = { bg = palette.bg },
    LazyFloat = { bg = palette.bg },
    LazyTitle = { fg = palette.accent, bold = true },
    LazyComment = { fg = palette.comment, italic = true },
    LazyButton = { fg = palette.bg, bg = palette.accent_light },
    LazyButtonActive = { fg = palette.bg, bg = palette.accent },
    LazyTaskRunning = { fg = palette.operator },
    LazyTaskSuccess = { fg = palette.string },
    LazyTaskError = { fg = palette.number },
    LazyProgressTodo = { fg = palette.bg_sel },
    LazyProgressDone = { fg = palette.accent },
    LazyInput = { bg = palette.bg_input },
    LazyReasonPlugin = { fg = palette.string },
    LazyReasonStart = { fg = palette.accent },
    LazyReasonKey = { fg = palette.operator },
    LazyReasonCmd = { fg = palette.diff_add },
    LazyReasonEvent = { fg = palette.accent_light },
    LazyReasonFt = { fg = palette.type },

    NoiceMsg = { fg = palette.fg },
    NoiceLspProgressTitle = { fg = palette.fg },
    NoiceMsgErrorMsg = { fg = palette.number },
    NoiceMsgWarningMsg = { fg = palette.operator },
    NoiceTitle = { fg = palette.accent, bold = true },
    NoicePopupmenu = { bg = palette.bg_input },
    NoiceCompletionItemKindIdentifier = { fg = palette.identifier },
    NoiceCompletionItemKindKeyword = { fg = palette.accent, bold = true },
    NoiceCompletionItemKindFunction = { fg = palette.function_blue },
    NoiceCompletionItemKindConstructor = { fg = palette.accent_light },
    NoiceCompletionItemKindField = { fg = palette.variable },
    NoiceCompletionItemKindType = { fg = palette.type },
    NoiceCompletionItemKindClass = { fg = palette.accent_light },
    NoiceCompletionItemKindMethod = { fg = palette.function_blue },
    NoiceCompletionItemKindProperty = { fg = palette.variable },
    NoiceCompletionItemKindVariable = { fg = palette.identifier },
    NoiceCompletionItemKindConstant = { fg = palette.identifier },
    NoiceCompletionItemKindInterface = { fg = palette.accent_light },
    NoiceCompletionItemKindModule = { fg = palette.accent_light, italic = true },
    NoiceCompletionItemKindSnippet = { fg = palette.operator },
    NoiceCompletionItemKindFile = { fg = palette.fg },
    NoiceCompletionItemKindFolder = { fg = palette.accent_light },
    NoiceCompletionItemKindColor = { fg = palette.string },
    NoiceCompletionItemKindText = { fg = palette.fg },
    NoiceCompletionItemKindEnum = { fg = palette.identifier },
    NoiceCompletionItemKindValue = { fg = palette.identifier },
    NoiceCompletionItemKindUnit = { fg = palette.operator },
    NoiceCompletionItemKindMacro = { fg = palette.library },
    NoiceCompletionItemKindReference = { fg = palette.accent_light },
    NoiceCompletionItemKindOperator = { fg = palette.operator },
    NoiceCompletionItemKindStruct = { fg = palette.accent_light },
    NoiceCompletionItemKindFunctionMethod = { fg = palette.function_blue },

    WhichKey = { fg = palette.operator },
    WhichKeyGroup = { fg = palette.accent },
    WhichKeySeparator = { fg = palette.bg_sel },
    WhichKeyDesc = { fg = palette.fg },
    WhichKeyFloat = { bg = palette.bg },
    WhichKeyBorder = { fg = palette.accent_light, bg = palette.bg },
    WhichKeyValue = { fg = palette.accent_light },

    SnacksNormal = { bg = palette.bg },
    SnacksNormalNC = { bg = palette.bg },
    SnacksInput = { bg = palette.bg_input },
    SnacksInputBorder = { fg = palette.accent_light, bg = palette.bg },
    SnacksInputTitle = { fg = palette.accent, bg = palette.bg },
    SnacksNotifierBorder = { fg = palette.accent_light, bg = palette.bg },
    SnacksNotifierTitle = { fg = palette.fg, bg = palette.bg },
    SnacksNotifierBody = { bg = palette.bg },
    SnacksNotifierError = { fg = palette.number, bg = palette.bg },
    SnacksNotifierWarn = { fg = palette.operator, bg = palette.bg },
    SnacksNotifierInfo = { fg = palette.accent, bg = palette.bg },
    SnacksNotifierDebug = { fg = palette.bg_sel, bg = palette.bg },
    SnacksNotifierTrace = { fg = palette.bg_sel, bg = palette.bg },
    SnacksPicker = { bg = palette.bg },
    SnacksPickerBorder = { fg = palette.accent_light, bg = palette.bg },
    SnacksPickerTitle = { fg = palette.accent, bg = palette.bg },
    SnacksPickerPrompt = { fg = palette.fg },
    SnacksPickerHeaderTitle = { fg = palette.accent, bg = palette.bg },
    SnacksPickerHeaderText = { fg = palette.accent_light },
    SnacksPickerSelection = { fg = palette.bg, bg = palette.accent },
    SnacksPickerPreviewTitle = { fg = palette.string, bg = palette.bg },
    SnacksPickerPreviewBorder = { fg = palette.bg_sel, bg = palette.bg },
    SnacksPickerListCursorLine = { bg = palette.bg_sel },
    SnacksIconHint = { fg = palette.accent_light },
    SnacksIconInfo = { fg = palette.accent },
    SnacksIconWarn = { fg = palette.operator },
    SnacksIconError = { fg = palette.number },
    SnacksIndent = { fg = palette.bg_input },
    SnacksIndentBlank = { fg = palette.bg },
    SnacksTerminal = { fg = palette.fg, bg = palette.bg },
    SnacksDashboardTitle = { fg = palette.accent, bold = true },
    SnacksDashboardHeader = { fg = palette.accent_light, bold = true },
    SnacksDashboardIcon = { fg = palette.operator },
    SnacksDashboardButton = { fg = palette.fg },
    SnacksDashboardButtonDots = { fg = palette.bg_sel },
    SnacksDashboardDesc = { fg = palette.accent_light },
    SnacksDashboardFooter = { fg = palette.bg_sel },
    SnacksDashboardKey = { fg = palette.operator },

    -- Bufferline owns the layout colours of its tab bar: it derives every state
    -- from Normal and applies the decorated groups with `default = true`. The
    -- selected tab is the exception: the theme pins its background to the window
    -- bar's, and only its background (see `M.setup`), so every decoration the
    -- user chose (bold/italic, the indicator's underline) is left to bufferline.
    -- The inactive states get the neutral foreground (bufferline would take
    -- Comment), and their background mirrors bufferline's derivation
    -- (`bg_inactive` and `bg_visible`), so a marker never repaints the tab.
    BufferLineBackground = { fg = palette.fg, bg = bg_inactive },
    BufferLineBufferVisible = { fg = palette.fg, bg = bg_visible },
    BufferLineModified = { fg = palette.operator, bg = bg_inactive },
    BufferLineModifiedVisible = { fg = palette.operator, bg = bg_visible },
    BufferLineCloseButton = { fg = palette.fg, bg = bg_inactive },
    BufferLineCloseButtonVisible = { fg = palette.fg, bg = bg_visible },
    BufferLineNumbers = { fg = palette.fg, bg = bg_inactive },
    BufferLineNumbersVisible = { fg = palette.fg, bg = bg_visible },
    BufferLineDuplicate = { fg = palette.bg_sel, bg = bg_inactive },
    BufferLineDuplicateVisible = { fg = palette.bg_sel, bg = bg_visible },
    BufferLineError = { fg = palette.number, bg = bg_inactive },
    BufferLineErrorVisible = { fg = palette.number, bg = bg_visible },
    BufferLineErrorDiagnostic = { fg = palette.number, bg = bg_inactive },
    BufferLineErrorDiagnosticVisible = { fg = palette.number, bg = bg_visible },
    BufferLineWarning = { fg = palette.operator, bg = bg_inactive },
    BufferLineWarningVisible = { fg = palette.operator, bg = bg_visible },
    BufferLineWarningDiagnostic = { fg = palette.operator, bg = bg_inactive },
    BufferLineWarningDiagnosticVisible = { fg = palette.operator, bg = bg_visible },
    BufferLineInfo = { fg = palette.accent, bg = bg_inactive },
    BufferLineInfoVisible = { fg = palette.accent, bg = bg_visible },
    BufferLineInfoDiagnostic = { fg = palette.accent, bg = bg_inactive },
    BufferLineInfoDiagnosticVisible = { fg = palette.accent, bg = bg_visible },
    BufferLineHint = { fg = palette.accent_light, bg = bg_inactive },
    BufferLineHintVisible = { fg = palette.accent_light, bg = bg_visible },
    BufferLineHintDiagnostic = { fg = palette.accent_light, bg = bg_inactive },
    BufferLineHintDiagnosticVisible = { fg = palette.accent_light, bg = bg_visible },
    BufferLineTab = { fg = palette.fg, bg = bg_inactive },

    MasonNormal = { fg = palette.fg, bg = palette.bg },
    MasonHeader = { fg = palette.bg, bg = palette.accent },
    MasonHighlight = { fg = palette.accent },
    MasonHighlightBlock = { fg = palette.bg, bg = palette.accent_light },
    MasonHighlightBlockBold = { fg = palette.bg, bg = palette.accent },
    MasonMuted = { fg = palette.bg_sel },
    MasonMutedBlock = { fg = palette.fg, bg = palette.bg_sel },
    MasonMutedBlockBold = { fg = palette.fg, bg = palette.bg_sel },
    MasonHeaderSecondary = { fg = palette.bg, bg = palette.bg_sel },
    MasonPopup = { fg = palette.fg, bg = palette.bg },
    MasonPopupBorder = { fg = palette.accent_light, bg = palette.bg },
    MasonPopupBold = { fg = palette.fg, bold = true },
    MasonPopupDim = { fg = palette.bg_sel },
    MasonPopupError = { fg = palette.number },
    MasonPopupHint = { fg = palette.accent_light },
    MasonPopupInfo = { fg = palette.accent },
    MasonPopupLink = { fg = palette.accent_light, underline = true },
    MasonPopupMuted = { fg = palette.bg_sel },
    MasonPopupWarning = { fg = palette.operator },

    TroubleNormal = { bg = palette.bg },
    TroubleSignError = { fg = palette.number },
    TroubleSignWarning = { fg = palette.operator },
    TroubleSignInformation = { fg = palette.accent },
    TroubleSignHint = { fg = palette.accent_light },
    TroubleTextError = { fg = palette.number },
    TroubleTextWarning = { fg = palette.operator },
    TroubleTextInformation = { fg = palette.accent },
    TroubleTextHint = { fg = palette.accent_light },
    TroubleCount = { fg = palette.bg, bg = palette.number },
    TroubleIndent = { fg = palette.bg_input },
    TroubleFoldIcon = { fg = palette.accent_light },
    TroubleSource = { fg = palette.accent_light },

    -- blink.cmp, in its own names: nvim-cmp's `CmpItem*` groups reached nothing
    -- once blink replaced it, and blink leaves `appearance.use_nvim_cmp_as_default`
    -- at `false` (as LazyVim does), which links `BlinkCmpKind*` to `PmenuKind` and
    -- leaves the label groups with no fallback at all. So these are defined here
    -- rather than inherited. The window groups fall on groups this theme already
    -- defines, with one exception below.
    BlinkCmpLabel = { fg = palette.fg },
    BlinkCmpLabelMatch = { fg = palette.accent, bold = true },
    BlinkCmpLabelDeprecated = { fg = palette.bg_sel },
    BlinkCmpLabelDetail = { fg = palette.comment },
    BlinkCmpLabelDescription = { fg = palette.comment },
    BlinkCmpSource = { fg = palette.comment },
    -- Generic fallback for a kind this theme does not list, which blink adds for
    -- any item whose kind it cannot name.
    BlinkCmpKind = { fg = palette.fg },
    BlinkCmpKindText = { fg = palette.fg },
    BlinkCmpKindMethod = { fg = palette.function_blue },
    BlinkCmpKindFunction = { fg = palette.function_blue },
    BlinkCmpKindConstructor = { fg = palette.accent_light },
    BlinkCmpKindField = { fg = palette.variable },
    BlinkCmpKindVariable = { fg = palette.identifier },
    BlinkCmpKindClass = { fg = palette.accent_light },
    BlinkCmpKindInterface = { fg = palette.accent_light },
    BlinkCmpKindModule = { fg = palette.accent_light, italic = true },
    BlinkCmpKindProperty = { fg = palette.variable },
    BlinkCmpKindUnit = { fg = palette.operator },
    BlinkCmpKindValue = { fg = palette.identifier },
    BlinkCmpKindEnum = { fg = palette.identifier },
    BlinkCmpKindKeyword = { fg = palette.accent },
    BlinkCmpKindSnippet = { fg = palette.operator },
    BlinkCmpKindColor = { fg = palette.string },
    BlinkCmpKindFile = { fg = palette.fg },
    BlinkCmpKindReference = { fg = palette.accent_light },
    BlinkCmpKindFolder = { fg = palette.accent_light },
    BlinkCmpKindEnumMember = { fg = palette.variable },
    BlinkCmpKindConstant = { fg = palette.identifier },
    BlinkCmpKindStruct = { fg = palette.accent_light },
    BlinkCmpKindEvent = { fg = palette.accent },
    BlinkCmpKindOperator = { fg = palette.operator },
    BlinkCmpKindTypeParameter = { fg = palette.type },

    BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },

    -- The documentation window's border, which wears the accent like every other
    -- float: blink's fallback for it is `NormalFloat`, the colour of the text, so
    -- the outline would read as part of the text it frames.
    BlinkCmpDocBorder = { link = "FloatBorder" },

    FlashLabel = { fg = palette.bg, bg = palette.operator },
    FlashMatch = { fg = palette.bg, bg = palette.accent },
    FlashLabelSel = { fg = palette.bg, bg = palette.identifier },
    FlashBackdrop = { bg = palette.bg_dark },
    FlashTreesitter = { fg = palette.bg, bg = palette.string },
    FlashCursor = { fg = palette.bg, bg = palette.fg },
    FlashTag = { fg = palette.bg, bg = palette.accent_light },
    FlashRare = { fg = palette.bg, bg = palette.library },

    IndentBlanklineChar = { fg = palette.bg_input },
    IndentBlanklineContextChar = { fg = palette.accent },
    IndentBlanklineContextStart = { fg = palette.accent },

    TodoBg = { fg = palette.bg, bg = palette.accent },
    TodoBgComment = { fg = palette.bg, bg = palette.bg_sel },
    TodoBgError = { fg = palette.bg, bg = palette.number },
    TodoBgFix = { fg = palette.bg, bg = palette.accent_light },
    TodoBgHover = { fg = palette.bg, bg = palette.function_blue },
    TodoBgInfo = { fg = palette.bg, bg = palette.string },
    TodoBgNote = { fg = palette.bg, bg = palette.accent_light },
    TodoBgPerf = { fg = palette.bg, bg = palette.operator },
    TodoBgTest = { fg = palette.bg, bg = palette.diff_add },
    TodoBgWarning = { fg = palette.bg, bg = palette.operator },
    TodoSignInfo = { fg = palette.string },
    TodoSignWarning = { fg = palette.operator },
    TodoSignError = { fg = palette.number },
    TodoSignComment = { fg = palette.bg_sel },
    TodoSignFix = { fg = palette.accent_light },
    TodoSignHover = { fg = palette.function_blue },
    TodoSignNote = { fg = palette.accent_light },
    TodoSignPerf = { fg = palette.operator },
    TodoSignTest = { fg = palette.diff_add },

    TelescopeSelection = { bg = palette.bg_sel },
    TelescopeSelectionCaret = { fg = palette.operator },
    TelescopeMatching = { fg = palette.accent, bold = true },
    TelescopeBorder = { fg = palette.accent_light, bg = palette.bg },
    TelescopePromptBorder = { fg = palette.accent_light, bg = palette.bg },
    TelescopePrompt = { bg = palette.bg },
    TelescopePromptTitle = { fg = palette.bg, bg = palette.accent },
    TelescopeResultTitle = { fg = palette.bg, bg = palette.bg_sel },
    TelescopePreviewTitle = { fg = palette.bg, bg = palette.string },
    TelescopeMultiSelection = { fg = palette.identifier },
    TelescopeMultiIcon = { fg = palette.accent },
    TelescopeTitle = { fg = palette.bg, bg = palette.bg_sel },
    TelescopePreviewLink = { fg = palette.accent_light },
    TelescopePreviewSize = { fg = palette.operator },
    TelescopePromptNormal = { bg = palette.bg },
    TelescopePromptPrefix = { fg = palette.operator },
    TelescopeResultsNormal = { bg = palette.bg },
    TelescopePreviewNormal = { bg = palette.bg },

    -- fzf-lua's `path.dirname_first` formatter paints the directory half of each
    -- entry with `FzfLuaDirPart`, which upstream links to `Comment` to push it
    -- back, because fzf-lua matches file names and not directory names. `Comment`
    -- is the bright green of the syntax here, so the prefix takes the colour the
    -- theme gives the text it de-emphasises: still readable, a step under the
    -- file name.
    FzfLuaDirPart = { fg = palette.bg_sel },

    NvimTreeRootFolder = { fg = palette.operator, bold = true },
    NvimTreeIndentMarker = { fg = palette.bg_sel },
    NvimTreeGitDirty = { fg = palette.operator },
    NvimTreeGitStaged = { fg = palette.accent },
    NvimTreeGitMerge = { fg = palette.operator },
    NvimTreeGitRenamed = { fg = palette.accent_light },
    NvimTreeGitDeleted = { fg = palette.number },
    NvimTreeOpenedFile = { fg = palette.fg, bg = palette.bg_input },
    NvimTreeSymlink = { fg = palette.accent_light },
    NvimTreeEmptyFolderName = { fg = palette.bg_sel },
    NvimTreeFolderName = { fg = palette.accent_light },
    NvimTreeFolderIcon = { fg = palette.accent_light },

    -- neo-tree, the file explorer: the groups the plugin would otherwise paint
    -- with its own greys.
    NeoTreeRootName = { fg = palette.operator, bold = true },
    NeoTreeDirectoryName = { fg = palette.accent_light },
    NeoTreeDirectoryIcon = { fg = palette.accent_light },
    NeoTreeFileNameOpened = { fg = palette.fg, bold = true },
    NeoTreeIndentMarker = { fg = palette.bg_sel },
    NeoTreeExpander = { fg = palette.bg_sel },
    NeoTreeCursorLine = { bg = palette.bg_input },
    NeoTreeSelected = { fg = palette.fg, bg = palette.bg_sel },
    NeoTreeDimText = { fg = palette.comment },
    NeoTreeFadeText1 = { fg = palette.comment },
    NeoTreeDotfile = { fg = palette.comment },
    NeoTreeMessage = { fg = palette.comment, italic = true },
    NeoTreeFilterTerm = { fg = palette.accent, bold = true },
    NeoTreeModified = { fg = palette.operator },
    NeoTreePreview = { bg = palette.bg_sel },
    NeoTreeGitConflict = { fg = palette.number, bold = true },
    NeoTreeGitUntracked = { fg = palette.string, italic = true },
    NeoTreeTabActive = { fg = palette.fg, bold = true },
    NeoTreeTabInactive = { fg = palette.bg_sel, bg = palette.bg_dark },
    NeoTreeFloatTitle = { fg = palette.accent, bg = palette.bg },

    -- nvim-navic, the breadcrumbs of the winbar: the plugin reads the colour of
    -- every symbol kind from these groups, and it paints them only when its
    -- `highlight` option is on. Each icon wears the colour of the syntax role
    -- it names, so the breadcrumb matches the buffer it summarises.
    NavicText = { fg = palette.fg },
    NavicSeparator = { fg = palette.bg_sel },
    NavicIconsFile = { fg = palette.fg },
    NavicIconsModule = { fg = palette.accent_light, italic = true },
    NavicIconsNamespace = { fg = palette.accent_light, italic = true },
    NavicIconsPackage = { fg = palette.accent_light },
    NavicIconsClass = { fg = palette.accent_light },
    NavicIconsMethod = { fg = palette.function_blue },
    NavicIconsProperty = { fg = palette.variable },
    NavicIconsField = { fg = palette.variable },
    NavicIconsConstructor = { fg = palette.accent_light },
    NavicIconsEnum = { fg = palette.identifier },
    NavicIconsInterface = { fg = palette.accent_light },
    NavicIconsFunction = { fg = palette.function_blue },
    NavicIconsVariable = { fg = palette.variable },
    NavicIconsConstant = { fg = palette.identifier },
    NavicIconsString = { fg = palette.string },
    NavicIconsNumber = { fg = palette.number },
    NavicIconsBoolean = { fg = palette.accent, bold = true },
    NavicIconsArray = { fg = palette.type },
    NavicIconsObject = { fg = palette.type },
    NavicIconsKey = { fg = palette.variable },
    NavicIconsNull = { fg = palette.comment },
    NavicIconsEnumMember = { fg = palette.identifier },
    NavicIconsStruct = { fg = palette.accent_light },
    NavicIconsEvent = { fg = palette.accent },
    NavicIconsOperator = { fg = palette.operator },
    NavicIconsTypeParameter = { fg = palette.type },
    NavicIconsText = { fg = palette.fg },

    -- avante.nvim, the AI assistant: the titles of its windows, the buttons of
    -- its confirmations, the spinners and tasks of its state line, the prompt
    -- input, the separators of its sidebar, the conflicts of its diff, and the
    -- regions it marks for deletion. The plugin reads every group from the
    -- colourscheme and skips the ones that are already set, so these win over
    -- its own One Dark defaults.
    AvanteTitle = { fg = palette.bg, bg = palette.accent },
    AvanteReversedTitle = { fg = palette.accent, bg = palette.bg },
    AvanteSubtitle = { fg = palette.bg, bg = palette.function_blue },
    AvanteReversedSubtitle = { fg = palette.function_blue, bg = palette.bg },
    AvanteThirdTitle = { fg = palette.fg, bg = palette.bg_sel },
    AvanteReversedThirdTitle = { fg = palette.bg_sel, bg = palette.bg },

    AvanteSuggestion = { link = "Comment" },
    AvanteAnnotation = { link = "Comment" },
    AvantePopupHint = { link = "NormalFloat" },
    AvanteInlineHint = { link = "Keyword" },

    AvanteToBeDeleted = { fg = palette.bg, bg = palette.number, strikethrough = true },
    AvanteToBeDeletedWOStrikethrough = { fg = palette.bg, bg = palette.number },
    AvanteConfirmTitle = { fg = palette.bg, bg = palette.number },

    AvanteButtonDefault = { fg = palette.fg, bg = palette.bg_input },
    AvanteButtonDefaultHover = { fg = palette.bg, bg = palette.accent_light },
    AvanteButtonPrimary = { fg = palette.bg, bg = palette.accent },
    AvanteButtonPrimaryHover = { fg = palette.bg, bg = palette.accent_light },
    AvanteButtonDanger = { fg = palette.bg, bg = palette.number },
    AvanteButtonDangerHover = { fg = palette.bg, bg = palette.diff_del },

    AvantePromptInput = { fg = palette.fg, bg = palette.bg_input },
    AvantePromptInputBorder = { link = "FloatBorder" },

    AvanteSidebarWinSeparator = { fg = palette.bg_border, bg = palette.bg },
    AvanteSidebarWinHorizontalSeparator = { fg = palette.bg_border, bg = palette.bg },
    AvanteSidebarNormal = { link = "NormalFloat" },
    AvanteCommentFg = { fg = palette.comment },
    AvanteReversedNormal = { fg = palette.bg, bg = palette.fg },

    AvanteStateSpinnerGenerating = { fg = palette.bg, bg = palette.operator },
    AvanteStateSpinnerToolCalling = { fg = palette.bg, bg = palette.function_blue },
    AvanteStateSpinnerFailed = { fg = palette.bg, bg = palette.number },
    AvanteStateSpinnerSucceeded = { fg = palette.bg, bg = palette.string },
    AvanteStateSpinnerSearching = { fg = palette.bg, bg = palette.type },
    AvanteStateSpinnerThinking = { fg = palette.bg, bg = palette.type },
    AvanteStateSpinnerCompacting = { fg = palette.bg, bg = palette.type },

    AvanteTaskRunning = { fg = palette.operator, bg = palette.bg },
    AvanteTaskCompleted = { fg = palette.string, bg = palette.bg },
    AvanteTaskFailed = { fg = palette.number, bg = palette.bg },
    AvanteThinking = { fg = palette.type, bg = palette.bg },

    AvanteConflictCurrent = { fg = palette.bg, bg = palette.diff_del, bold = true },
    AvanteConflictCurrentLabel = { fg = palette.bg, bg = palette.number },
    AvanteConflictIncoming = { fg = palette.bg, bg = palette.bg_sel, bold = true },
    AvanteConflictIncomingLabel = { fg = palette.bg, bg = palette.bg_hover },
  }
end

-- The colours of the rainbow delimiters.
--
-- The rainbow-delimiters plugin paints the delimiters of a buffer with the
-- highlight groups it is told to use, and it reads their colours from the
-- colourscheme. A group that the colourscheme does not define has no colour
-- to give, so the rainbow does not show. These are the seven groups the
-- plugin uses by default, one for each level of nesting.
local function rainbow(palette)
  return {
    RainbowDelimiterRed = { fg = palette.diff_del },
    RainbowDelimiterOrange = { fg = palette.status_debug },
    RainbowDelimiterYellow = { fg = palette.operator },
    RainbowDelimiterGreen = { fg = palette.string },
    RainbowDelimiterCyan = { fg = palette.diff_add },
    RainbowDelimiterBlue = { fg = palette.accent },
    RainbowDelimiterViolet = { fg = palette.function_blue },
  }
end

function M.setup(spec)
  vim.g.colors_name = spec.name
  vim.o.background = spec.background

  for _, set in ipairs({ groups, treesitter, diagnostics, git, plugins, rainbow }) do
    for group, hl in pairs(set(spec.palette, spec.background)) do
      vim.api.nvim_set_hl(0, group, hl)
    end
  end

  -- bufferline derives the selected state from Normal and applies it with
  -- `default = true`, so the theme overrides only the background of the
  -- selected groups: the group bufferline has set is read and re-set with the
  -- background replaced and the decorations bufferline derived for the user's
  -- configuration (bold/italic, the indicator's underline) kept. The icon of a
  -- buffer is painted by a group bufferline builds from its own
  -- `buffer_selected` table, so that table is pinned too, and the icon follows
  -- it.
  local function pin_selected_background()
    local bufferline = package.loaded["bufferline.config"]
    local config = bufferline and bufferline.get and bufferline.get()
    local highlights = config and config.highlights

    local selected = {
      { "BufferLineBufferSelected", "buffer_selected" },
      { "BufferLineNumbersSelected", "numbers_selected" },
      { "BufferLineDiagnosticSelected", "diagnostic_selected" },
      { "BufferLineCloseButtonSelected", "close_button_selected" },
      { "BufferLineModifiedSelected", "modified_selected" },
      { "BufferLineDuplicateSelected", "duplicate_selected" },
      { "BufferLinePickSelected", "pick_selected" },
      { "BufferLineErrorSelected", "error_selected" },
      { "BufferLineErrorDiagnosticSelected", "error_diagnostic_selected" },
      { "BufferLineWarningSelected", "warning_selected" },
      { "BufferLineWarningDiagnosticSelected", "warning_diagnostic_selected" },
      { "BufferLineInfoSelected", "info_selected" },
      { "BufferLineInfoDiagnosticSelected", "info_diagnostic_selected" },
      { "BufferLineHintSelected", "hint_selected" },
      { "BufferLineHintDiagnosticSelected", "hint_diagnostic_selected" },
      { "BufferLineSeparatorSelected", "separator_selected" },
      { "BufferLineTabSeparatorSelected", "tab_separator_selected" },
      { "BufferLineTabSelected", "tab_selected" },
      { "BufferLineIndicatorSelected", "indicator_selected" },
    }

    for _, item in ipairs(selected) do
      local group, key = item[1], item[2]
      local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
      if next(hl) then
        local want = highlights and highlights[key]
        if want then
          hl.fg = want.fg
          hl.sp = want.sp
          hl.bold = want.bold
          hl.italic = want.italic
          hl.underline = want.underline
        end
        hl.bg = spec.palette.bg_light
        hl.default = false
        vim.api.nvim_set_hl(0, group, hl)
      end
    end

    local parent = highlights and highlights.buffer_selected
    if parent then
      parent.bg = spec.palette.bg_light
    end

    -- An icon group bufferline has already created is re-set the way bufferline
    -- builds it, so a runtime switch of the colourscheme does not leave it on
    -- the previous palette.
    local ok, devicons = pcall(require, "nvim-web-devicons")
    if ok and devicons.get_icons and parent then
      for _, icon in pairs(devicons.get_icons()) do
        local group = "BufferLineDevIcon" .. icon.name .. "Selected"
        local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
        if next(hl) then
          hl.bg = spec.palette.bg_light
          hl.sp = parent.sp
          hl.underline = parent.underline
          hl.default = false
          vim.api.nvim_set_hl(0, group, hl)
        end
      end
    end
  end

  pin_selected_background()
  vim.schedule(pin_selected_background)
  local augroup = vim.api.nvim_create_augroup("blueforest-bufferline", { clear = true })
  vim.api.nvim_create_autocmd("ColorScheme", { group = augroup, callback = pin_selected_background })
end

return M
