-- SPDX-License-Identifier: MPL-2.0
--
-- The probe of the theme check.
--
-- It reads the paths of the packages from the environment, so that the check
-- does not have to write them into the script.
--
-- The theme is a plugin, so it is put on the runtimepath the way Home
-- Manager puts it there, and lualine is put there as well.

local theme = assert(os.getenv("BLUEFOREST_THEME"), "the theme of the package is not set")
local lualine = assert(os.getenv("BLUEFOREST_LUALINE"), "lualine is not set")
local devicons = assert(os.getenv("BLUEFOREST_DEVICONS"), "nvim-web-devicons is not set")

vim.opt.runtimepath:append(theme)
vim.opt.runtimepath:append(lualine)
vim.opt.runtimepath:append(devicons)

-- Neovim reads a colourscheme from the `colors` directory of the
-- runtimepath, and the name of the theme is the name of the file.
vim.cmd.colorscheme("blueforest")
assert(vim.g.colors_name == "blueforest", "the colourscheme did not set its name")

-- bufferline derives the backgrounds of its states from Normal, and the theme
-- mirrors that derivation. Set it up so the derived groups are checked too. The
-- indicator is the underline one, so the check proves that the theme keeps the
-- decoration the user chose instead of hardcoding it.
local bufferline = assert(os.getenv("BLUEFOREST_BUFFERLINE"), "bufferline is not set")
vim.opt.runtimepath:append(bufferline)
require("bufferline").setup({
  options = { separator_style = "slope", diagnostics = "nvim_lsp", indicator = { style = "underline" } },
})

-- The theme pins the background of the selected groups after bufferline has
-- derived them, so let the scheduled pinning run before the tab bar is rendered
-- and the icon groups are created.
vim.wait(0)

-- The icon of a buffer is painted by a group bufferline builds from its own
-- `buffer_selected` table, so the theme pins it by name. Render the tab bar
-- once, so the icon group is created the way bufferline creates it and the
-- pinning is proved to hold.
require("nvim-web-devicons")
vim.cmd("edit " .. vim.fn.tempname() .. ".lua")
nvim_bufferline()

-- The themed markers and bodies mirror the backgrounds bufferline derives from
-- Normal, so neither can drift: derive for the mode that is loaded and compare
-- with what the theme set. The selected tab is the exception: the theme pins
-- its background to the window bar's, and keeps every decoration bufferline
-- derived, so the two are compared apart.
local function assert_bufferline_backgrounds(bg_light)
  local derived = require("bufferline.config").update_highlights().highlights
  for _, level in ipairs({ "Error", "Warning", "Info", "Hint" }) do
    for _, form in ipairs({ "", "Visible" }) do
      local body_hex = form == "" and derived.background.bg or derived.buffer_visible.bg
      local body = tonumber(body_hex:sub(2), 16)
      for _, group in ipairs({
        "BufferLine" .. level .. form,
        "BufferLine" .. level .. "Diagnostic" .. form,
      }) do
        local got = vim.api.nvim_get_hl(0, { name = group }).bg
        assert(got == body, string.format("%s.bg is %s, not the body %s", group, tostring(got), tostring(body)))
      end
    end
  end

  local selected = {
    BufferLineBufferSelected = "buffer_selected",
    BufferLineNumbersSelected = "numbers_selected",
    BufferLineDiagnosticSelected = "diagnostic_selected",
    BufferLineCloseButtonSelected = "close_button_selected",
    BufferLineModifiedSelected = "modified_selected",
    BufferLineDuplicateSelected = "duplicate_selected",
    BufferLinePickSelected = "pick_selected",
    BufferLineErrorSelected = "error_selected",
    BufferLineErrorDiagnosticSelected = "error_diagnostic_selected",
    BufferLineWarningSelected = "warning_selected",
    BufferLineWarningDiagnosticSelected = "warning_diagnostic_selected",
    BufferLineInfoSelected = "info_selected",
    BufferLineInfoDiagnosticSelected = "info_diagnostic_selected",
    BufferLineHintSelected = "hint_selected",
    BufferLineHintDiagnosticSelected = "hint_diagnostic_selected",
    BufferLineSeparatorSelected = "separator_selected",
    BufferLineTabSeparatorSelected = "tab_separator_selected",
    BufferLineTabSelected = "tab_selected",
    BufferLineIndicatorSelected = "indicator_selected",
  }
  local function check(group, attr, got, want)
    assert(got == want, string.format("%s.%s is %s, not %s", group, attr, tostring(got), tostring(want)))
  end

  for group, key in pairs(selected) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    local want = derived[key]
    check(group, "bg", hl.bg, bg_light)
    for _, attr in ipairs({ "fg", "sp" }) do
      local colour = want[attr] and tonumber(want[attr]:sub(2), 16) or nil
      check(group, attr, hl[attr], colour)
    end
    for _, attr in ipairs({ "underline", "bold", "italic" }) do
      check(group, attr, hl[attr] or false, want[attr] or false)
    end
  end
end

-- The colours of the theme are the ones of the repository.
local expected = {
  Normal = { fg = 0xd0d0d0, bg = 0x141f2e },
  Comment = { fg = 0xa0ffa0 },
  String = { fg = 0x80ff80 },
  DiagnosticError = { fg = 0xff8080 },
  RainbowDelimiterRed = { fg = 0xdc322f },
  RainbowDelimiterViolet = { fg = 0xa2cff5 },
  NeoTreeRootName = { fg = 0xffcc33 },
  NeoTreeDirectoryIcon = { fg = 0x91ccff },

  -- The groups of nvim-navic, which the plugin reads from the colourscheme.
  -- One per colour of the breadcrumbs, so every role is proved to resolve.
  NavicText = { fg = 0xd0d0d0 },
  NavicSeparator = { fg = 0x3a5f8a },
  NavicIconsModule = { fg = 0x91ccff },
  NavicIconsFunction = { fg = 0xa2cff5 },
  NavicIconsVariable = { fg = 0xfffab1 },
  NavicIconsEnum = { fg = 0xf7ff66 },
  NavicIconsString = { fg = 0x80ff80 },
  NavicIconsNumber = { fg = 0xff8080 },
  NavicIconsBoolean = { fg = 0x0099ff },
  NavicIconsArray = { fg = 0x808000 },
  NavicIconsNull = { fg = 0xa0ffa0 },
  NavicIconsOperator = { fg = 0xffcc33 },

  -- The markers of bufferline, one group per severity and form: the marker of
  -- the buffer wears the base or the visible group, and its count wears the
  -- diagnostic one. Every one is asserted, so a severity cannot go unstyled,
  -- and their background is the one bufferline derives for the state, so a
  -- marker cannot repaint the tab around it.
  BufferLineError = { fg = 0xff8080, bg = 0x0f1722 },
  BufferLineErrorVisible = { fg = 0xff8080, bg = 0x121c2a },
  BufferLineErrorDiagnostic = { fg = 0xff8080, bg = 0x0f1722 },
  BufferLineErrorDiagnosticVisible = { fg = 0xff8080, bg = 0x121c2a },
  BufferLineWarning = { fg = 0xffcc33, bg = 0x0f1722 },
  BufferLineWarningVisible = { fg = 0xffcc33, bg = 0x121c2a },
  BufferLineWarningDiagnostic = { fg = 0xffcc33, bg = 0x0f1722 },
  BufferLineWarningDiagnosticVisible = { fg = 0xffcc33, bg = 0x121c2a },
  BufferLineInfo = { fg = 0x0099ff, bg = 0x0f1722 },
  BufferLineInfoVisible = { fg = 0x0099ff, bg = 0x121c2a },
  BufferLineInfoDiagnostic = { fg = 0x0099ff, bg = 0x0f1722 },
  BufferLineInfoDiagnosticVisible = { fg = 0x0099ff, bg = 0x121c2a },
  BufferLineHint = { fg = 0x91ccff, bg = 0x0f1722 },
  BufferLineHintVisible = { fg = 0x91ccff, bg = 0x121c2a },
  BufferLineHintDiagnostic = { fg = 0x91ccff, bg = 0x0f1722 },
  BufferLineHintDiagnosticVisible = { fg = 0x91ccff, bg = 0x121c2a },

  -- The inactive states wear the neutral foreground, not Comment, on the body
  -- bufferline derives for them. The selected tab is asserted apart, by the
  -- bufferline check below.
  BufferLineBackground = { fg = 0xd0d0d0, bg = 0x0f1722 },
  BufferLineBufferVisible = { fg = 0xd0d0d0, bg = 0x121c2a },
  BufferLineCloseButtonVisible = { fg = 0xd0d0d0, bg = 0x121c2a },
  BufferLineNumbers = { fg = 0xd0d0d0, bg = 0x0f1722 },
  BufferLineNumbersVisible = { fg = 0xd0d0d0, bg = 0x121c2a },

  -- The groups of the shell, which the other applications of the repository
  -- paint with the same colours: the command is a function, the arguments
  -- are parameters, and the variables are variables.
  ["@comment"] = { fg = 0xa0ffa0 },
  ["@function.call"] = { fg = 0xa2cff5 },
  ["@keyword.conditional"] = { fg = 0x0099ff },
  ["@number"] = { fg = 0xff8080 },
  ["@operator"] = { fg = 0xffcc33 },
  ["@punctuation.bracket"] = { fg = 0xe7e7e7 },
  ["@string"] = { fg = 0x80ff80 },
  ["@variable"] = { fg = 0xfffab1 },
  ["@variable.parameter"] = { fg = 0xe7e7e7 },

  -- The groups of avante.nvim, one per family: the titles, the links, the
  -- prompt, the buttons, the spinners, the tasks, the conflicts and the
  -- separators. The linked ones are asserted through the group they link to.
  AvanteTitle = { fg = 0x141f2e, bg = 0x0099ff },
  AvanteReversedTitle = { fg = 0x0099ff, bg = 0x141f2e },
  AvanteSubtitle = { fg = 0x141f2e, bg = 0xa2cff5 },
  AvanteThirdTitle = { fg = 0xd0d0d0, bg = 0x3a5f8a },
  AvanteSuggestion = { fg = 0xa0ffa0 },
  AvantePopupHint = { fg = 0xd0d0d0, bg = 0x141f2e },
  AvantePromptInput = { fg = 0xd0d0d0, bg = 0x1c2d42 },
  AvantePromptInputBorder = { fg = 0x91ccff, bg = 0x141f2e },
  AvanteButtonPrimary = { fg = 0x141f2e, bg = 0x0099ff },
  AvanteButtonDanger = { fg = 0x141f2e, bg = 0xff8080 },
  AvanteStateSpinnerSucceeded = { fg = 0x141f2e, bg = 0x80ff80 },
  AvanteTaskCompleted = { fg = 0x80ff80, bg = 0x141f2e },
  AvanteConflictCurrent = { fg = 0x141f2e, bg = 0xdc322f },
  AvanteConflictIncoming = { fg = 0x141f2e, bg = 0x3a5f8a },
  AvanteSidebarWinSeparator = { fg = 0x333333, bg = 0x141f2e },
}

for group, colours in pairs(expected) do
  -- `link = false` resolves the groups the theme defines as a link, so a linked
  -- group is asserted through the colours it resolves to.
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  for what, colour in pairs(colours) do
    assert(hl[what] == colour, string.format("%s.%s is %s, not %s", group, what, tostring(hl[what]), tostring(colour)))
  end
end

-- The icon of the selected tab wears the window bar's background too, and
-- keeps the decoration bufferline derived for it, though bufferline builds its
-- group from its own table.
local selected_icon = vim.api.nvim_get_hl(0, { name = "BufferLineDevIconLuaSelected", link = false })
assert(
  selected_icon.bg == 0x1b2b40,
  string.format("the selected icon's background is %s, not the window bar's", tostring(selected_icon.bg))
)
assert(selected_icon.sp == 0xd0d0d0, string.format("the selected icon's underline is %s", tostring(selected_icon.sp)))
assert(selected_icon.underline == true, "the selected icon does not carry the underline")

-- fzf-lua paints the directory half of its `path.dirname_first` entries with
-- `FzfLuaDirPart`, which upstream links to `Comment` to push it back; the theme
-- keeps the intent without the green, so the resolved colour is the one it
-- gives the text it de-emphasises.
local fzf_dir_part = vim.api.nvim_get_hl(0, { name = "FzfLuaDirPart", link = false })
assert(fzf_dir_part.fg == 0x3a5f8a, "fzf-lua's directory part is not the de-emphasised colour")

assert_bufferline_backgrounds(0x1b2b40)

-- lualine reads its theme from the `lua/lualine/themes` directory of the
-- runtimepath.
local loader = require("lualine.utils.loader")
local lualineTheme = loader.load_theme("blueforest")
assert(lualineTheme.normal.a.bg == "#ffcc33", "lualine did not read the theme of the repository")

-- And lualine finds the theme on its own, because the name of the theme is
-- the name of the colourscheme.
local auto = require("lualine.themes.auto")
assert(auto.normal.a.bg == "#ffcc33", "lualine did not find the theme on its own")

-- The statusline is painted with it.
require("lualine").setup({ options = { theme = "blueforest" } })
local statusline = vim.api.nvim_get_hl(0, { name = "lualine_a_normal" })
assert(statusline.bg == 0xffcc33, "the statusline is not painted with the theme")

-- And every mode carries its own colour for the section of the mode, which
-- lualine paints with the highlight group of that mode.
local darkModes = {
  insert = 0x80ff80,
  visual = 0x3a5f8a,
  replace = 0xff8080,
  command = 0xf7ff66,
  terminal = 0x219186,
}
for mode, colour in pairs(darkModes) do
  local hl = vim.api.nvim_get_hl(0, { name = "lualine_a_" .. mode })
  assert(hl.bg == colour, string.format("lualine_a_%s is %s, not %s", mode, tostring(hl.bg), tostring(colour)))
end

-- `b`, `c` and `y` carry their own colour, so lualine's fallback from `x` to
-- `c` and from `y` to `b` never paints one with another's. The normal `x`
-- carries no background, so the statusline paints it with `StatusLine`.
local darkSections = {
  b = 0x273e5c,
  c = 0x1b2b40,
  y = 0x1b2b40,
}
for section, colour in pairs(darkSections) do
  local hl = vim.api.nvim_get_hl(0, { name = "lualine_" .. section .. "_normal" })
  assert(hl.bg == colour, string.format("lualine_%s_normal is %s, not %s", section, tostring(hl.bg), tostring(colour)))
end
local darkX = vim.api.nvim_get_hl(0, { name = "lualine_x_normal" })
assert(darkX.bg == nil, string.format("lualine_x_normal is %s, not transparent", tostring(darkX.bg)))
assert(
  vim.api.nvim_get_hl(0, { name = "StatusLine" }).bg == 0x1b2b40,
  "the statusline is not the colour the section wears"
)

-- `z` is left out on purpose, so lualine falls back to `a` and the last
-- section mirrors the mode at both ends of the statusline.
local highlight = require("lualine.highlight")
local mode_utils = require("lualine.utils.mode")
local getMode = mode_utils.get_mode
for _, m in ipairs({ "NORMAL", "INSERT", "VISUAL" }) do
  mode_utils.get_mode = function()
    return m
  end
  local wanted = string.format("%%#lualine_a_%s#", m:lower())
  assert(highlight.format_highlight("z", true) == wanted, string.format("z does not follow a in %s", m))
end
mode_utils.get_mode = getMode

-- The light variant is a colourscheme of its own, and Neovim reads it.
vim.cmd.colorscheme("blueforest-light")
assert(vim.g.colors_name == "blueforest-light", "the light colourscheme did not set its name")
assert(vim.o.background == "light", "the light colourscheme did not set the mode of the editor")

-- The tab bar is rendered again, so the icon group is re-created for the light
-- palette the way bufferline creates it.
vim.wait(0)
nvim_bufferline()

-- And its colours are the ones of the light palette of the repository.
local expectedLight = {
  Normal = { fg = 0x141f2e, bg = 0xe8ecf2 },
  Comment = { fg = 0x56697d },
  String = { fg = 0x1e5c1e },
  DiagnosticError = { fg = 0xb02a28 },
  RainbowDelimiterRed = { fg = 0xb02a28 },
  RainbowDelimiterViolet = { fg = 0x1b7a70 },
  NeoTreeRootName = { fg = 0xc57633 },
  NeoTreeDirectoryIcon = { fg = 0x1b7a70 },

  -- The groups of nvim-navic, in the light palette.
  NavicText = { fg = 0x141f2e },
  NavicSeparator = { fg = 0x3a5f8a },
  NavicIconsModule = { fg = 0x1b7a70 },
  NavicIconsFunction = { fg = 0x1b7a70 },
  NavicIconsVariable = { fg = 0x333333 },
  NavicIconsEnum = { fg = 0x1b2b40 },
  NavicIconsString = { fg = 0x1e5c1e },
  NavicIconsNumber = { fg = 0xb02a28 },
  NavicIconsBoolean = { fg = 0x3a5f8a },
  NavicIconsArray = { fg = 0x808000 },
  NavicIconsNull = { fg = 0x56697d },
  NavicIconsOperator = { fg = 0xc57633 },

  -- The markers of bufferline, in the light palette, over the backgrounds
  -- bufferline derives for a bright Normal.
  BufferLineError = { fg = 0xb02a28, bg = 0xcccfd4 },
  BufferLineErrorVisible = { fg = 0xb02a28, bg = 0xd5d9de },
  BufferLineErrorDiagnostic = { fg = 0xb02a28, bg = 0xcccfd4 },
  BufferLineErrorDiagnosticVisible = { fg = 0xb02a28, bg = 0xd5d9de },
  BufferLineWarning = { fg = 0xc57633, bg = 0xcccfd4 },
  BufferLineWarningVisible = { fg = 0xc57633, bg = 0xd5d9de },
  BufferLineWarningDiagnostic = { fg = 0xc57633, bg = 0xcccfd4 },
  BufferLineWarningDiagnosticVisible = { fg = 0xc57633, bg = 0xd5d9de },
  BufferLineInfo = { fg = 0x3a5f8a, bg = 0xcccfd4 },
  BufferLineInfoVisible = { fg = 0x3a5f8a, bg = 0xd5d9de },
  BufferLineInfoDiagnostic = { fg = 0x3a5f8a, bg = 0xcccfd4 },
  BufferLineInfoDiagnosticVisible = { fg = 0x3a5f8a, bg = 0xd5d9de },
  BufferLineHint = { fg = 0x1b7a70, bg = 0xcccfd4 },
  BufferLineHintVisible = { fg = 0x1b7a70, bg = 0xd5d9de },
  BufferLineHintDiagnostic = { fg = 0x1b7a70, bg = 0xcccfd4 },
  BufferLineHintDiagnosticVisible = { fg = 0x1b7a70, bg = 0xd5d9de },

  -- The inactive states in the light palette over the bodies bufferline
  -- derives for a bright Normal. The selected tab is asserted apart, by the
  -- bufferline check below.
  BufferLineBackground = { fg = 0x141f2e, bg = 0xcccfd4 },
  BufferLineBufferVisible = { fg = 0x141f2e, bg = 0xd5d9de },
  BufferLineCloseButtonVisible = { fg = 0x141f2e, bg = 0xd5d9de },
  BufferLineNumbers = { fg = 0x141f2e, bg = 0xcccfd4 },
  BufferLineNumbersVisible = { fg = 0x141f2e, bg = 0xd5d9de },

  ["@comment"] = { fg = 0x56697d },
  ["@function.call"] = { fg = 0x1b7a70 },
  ["@keyword.conditional"] = { fg = 0x3a5f8a },
  ["@number"] = { fg = 0xb02a28 },
  ["@operator"] = { fg = 0xc57633 },
  ["@punctuation.bracket"] = { fg = 0x333333 },
  ["@string"] = { fg = 0x1e5c1e },
  ["@variable"] = { fg = 0x333333 },
  ["@variable.parameter"] = { fg = 0x333333 },

  -- The groups of avante.nvim in the light palette.
  AvanteTitle = { fg = 0xe8ecf2, bg = 0x3a5f8a },
  AvanteReversedTitle = { fg = 0x3a5f8a, bg = 0xe8ecf2 },
  AvanteSubtitle = { fg = 0xe8ecf2, bg = 0x1b7a70 },
  AvanteThirdTitle = { fg = 0x141f2e, bg = 0x3a5f8a },
  AvanteSuggestion = { fg = 0x56697d },
  AvantePopupHint = { fg = 0x141f2e, bg = 0xe8ecf2 },
  AvantePromptInput = { fg = 0x141f2e, bg = 0xe0e4ea },
  AvantePromptInputBorder = { fg = 0x1b7a70, bg = 0xe8ecf2 },
  AvanteButtonPrimary = { fg = 0xe8ecf2, bg = 0x3a5f8a },
  AvanteButtonDanger = { fg = 0xe8ecf2, bg = 0xb02a28 },
  AvanteStateSpinnerSucceeded = { fg = 0xe8ecf2, bg = 0x1e5c1e },
  AvanteTaskCompleted = { fg = 0x1e5c1e, bg = 0xe8ecf2 },
  AvanteConflictCurrent = { fg = 0xe8ecf2, bg = 0xb02a28 },
  AvanteConflictIncoming = { fg = 0xe8ecf2, bg = 0x3a5f8a },
  AvanteSidebarWinSeparator = { fg = 0x7f8fa3, bg = 0xe8ecf2 },
}

for group, colours in pairs(expectedLight) do
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  for what, colour in pairs(colours) do
    assert(hl[what] == colour, string.format("%s.%s is %s, not %s", group, what, tostring(hl[what]), tostring(colour)))
  end
end

-- The icon of the selected tab wears the window bar's background too, and
-- keeps the decoration bufferline derived for it, in the light palette.
local selected_icon_light = vim.api.nvim_get_hl(0, { name = "BufferLineDevIconLuaSelected", link = false })
assert(
  selected_icon_light.bg == 0xe8ecf2,
  string.format("the light selected icon's background is %s, not the window bar's", tostring(selected_icon_light.bg))
)
assert(
  selected_icon_light.sp == 0x141f2e,
  string.format("the light selected icon's underline is %s", tostring(selected_icon_light.sp))
)
assert(selected_icon_light.underline == true, "the light selected icon does not carry the underline")

local fzf_dir_part_light = vim.api.nvim_get_hl(0, { name = "FzfLuaDirPart", link = false })
assert(fzf_dir_part_light.fg == 0x3a5f8a, "the light fzf-lua directory part is not the de-emphasised colour")

assert_bufferline_backgrounds(0xe8ecf2)

-- And lualine reads the light variant of its own theme as well.
local lualineLight = loader.load_theme("blueforest-light")
assert(lualineLight.normal.a.bg == "#FFCC33", "lualine did not read the light theme of the repository")

-- And lualine finds it on its own, because the name of the theme is the name
-- of the colourscheme. The theme is cached by lualine, and it was loaded
-- with the dark colourscheme, so the cache is dropped first.
package.loaded["lualine.themes.auto"] = nil
local autoLight = require("lualine.themes.auto")
assert(autoLight.normal.a.bg == "#FFCC33", "lualine did not find the light theme on its own")

-- And the light variant carries the colours of its modes as well.
require("lualine").setup({ options = { theme = "blueforest-light" } })
local lightModes = {
  insert = 0x1e5c1e,
  visual = 0x3a5f8a,
  replace = 0xb02a28,
  command = 0x1b2b40,
  terminal = 0x1b7a70,
}
for mode, colour in pairs(lightModes) do
  local hl = vim.api.nvim_get_hl(0, { name = "lualine_a_" .. mode })
  assert(hl.bg == colour, string.format("lualine_a_%s is %s, not %s", mode, tostring(hl.bg), tostring(colour)))
end

-- The sections of the light variant carry their own colours too, except the
-- normal `x`, which carries no background and wears `StatusLine`.
local lightSections = {
  b = 0x273e5c,
  c = 0xe8ecf2,
  y = 0xc9cdd3,
}
for section, colour in pairs(lightSections) do
  local hl = vim.api.nvim_get_hl(0, { name = "lualine_" .. section .. "_normal" })
  assert(hl.bg == colour, string.format("lualine_%s_normal is %s, not %s", section, tostring(hl.bg), tostring(colour)))
end
local lightX = vim.api.nvim_get_hl(0, { name = "lualine_x_normal" })
assert(lightX.bg == nil, string.format("lualine_x_normal is %s, not transparent", tostring(lightX.bg)))
assert(
  vim.api.nvim_get_hl(0, { name = "StatusLine" }).bg == 0xe8ecf2,
  "the light statusline is not the colour the section wears"
)

-- And `z` follows `a` in the light variant as well.
for _, m in ipairs({ "NORMAL", "INSERT", "VISUAL" }) do
  mode_utils.get_mode = function()
    return m
  end
  local wanted = string.format("%%#lualine_a_%s#", m:lower())
  assert(highlight.format_highlight("z", true) == wanted, string.format("the light z does not follow a in %s", m))
end
mode_utils.get_mode = getMode

print("the theme of the repository is the theme Neovim and lualine read")
