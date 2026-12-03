-- The BlueForest theme for lualine.
--
-- A port of BlueForest by mathias[at]decodified[dot]com, published at
-- <https://github.com/sirthias/BlueForest> under the CC BY 3.0 licence, and
-- distributed here under the CC BY 4.0 licence. See NOTICE.md.
--
-- lualine reads a table of colours rather than a colourscheme, so the palette
-- of the theme is written down here for the fourth time. The colours are the
-- ones of the colourscheme: the dark background of the editor, the yellow of
-- the operators and the blue of the functions.
--
-- The name of the theme is `blueforest`, the name of the file it is loaded
-- from. lualine finds it on its own: the `auto` theme looks the theme up by
-- the name of the colourscheme, which is `blueforest` as well.
--
-- Every section but the normal `x` carries its own colour, so lualine's
-- fallback from `x` to `c` and from `y` to `b` never paints one with another's,
-- and every mode carries its own colour for the section of the mode. The
-- normal `x` carries no background, so it wears the background of the line it
-- is on: `StatusLine` in the statusline and `WinBar` in the winbar. `z` is left
-- out on purpose: lualine falls back from `z` to `a`, so the last section
-- mirrors the first and the mode reaches both ends of the statusline.
return {
  normal = {
    a = { fg = "#0A101D", bg = "#ffcc33" },
    b = { fg = "#FFCC33", bg = "#273E5C" },
    c = { fg = "#D0D0D0", bg = "#1b2b40" },
    x = { fg = "#D0D0D0" },
    y = { fg = "#D0D0D0", bg = "#1b2b40" },
  },
  insert = {
    a = { fg = "#0A101D", bg = "#80ff80" },
  },
  visual = {
    a = { fg = "#0A101D", bg = "#3a5f8a" },
  },
  replace = {
    a = { fg = "#0A101D", bg = "#FF8080" },
  },
  command = {
    a = { fg = "#0A101D", bg = "#F7FF66" },
  },
  terminal = {
    a = { fg = "#0A101D", bg = "#219186" },
  },
  inactive = {
    a = { fg = "#e7e7e7", bg = "#0A101D" },
    b = { fg = "#e7e7e7", bg = "#0A101D" },
    c = { fg = "#e7e7e7", bg = "#0A101D" },
    x = { fg = "#e7e7e7", bg = "#0A101D" },
    y = { fg = "#e7e7e7", bg = "#0a101d" },
  },
}
