vim.cmd [[
try
  colorscheme catppuccin-macchiato
catch /^Vim\%((\a\+)\)\=E185/
  colorscheme default
endtry

" Set transparent backgrounds for standard and plugin UI groups
highlight Normal guibg=NONE ctermbg=NONE
highlight NormalNC guibg=NONE ctermbg=NONE
highlight EndOfBuffer guibg=NONE ctermbg=NONE
highlight Folded guibg=NONE ctermbg=NONE
highlight SignColumn guibg=NONE ctermbg=NONE
highlight VertSplit guibg=NONE ctermbg=NONE
highlight StatusLine guibg=NONE ctermbg=NONE
highlight StatusLineNC guibg=NONE ctermbg=NONE
highlight LineNr guibg=NONE ctermbg=NONE
highlight CursorLineNr guibg=NONE ctermbg=NONE
highlight TabLineFill guibg=NONE ctermbg=NONE
highlight TabLine guibg=NONE ctermbg=NONE
highlight TabLineSel guibg=NONE ctermbg=NONE
highlight Pmenu guibg=NONE ctermbg=NONE
highlight PmenuSel guibg=NONE ctermbg=NONE
highlight FloatBorder guibg=NONE ctermbg=NONE
highlight NormalFloat guibg=NONE ctermbg=NONE
highlight WinSeparator guibg=NONE ctermbg=NONE
highlight MsgArea guibg=NONE ctermbg=NONE
highlight TelescopeNormal guibg=NONE ctermbg=NONE
highlight TelescopeBorder guibg=NONE ctermbg=NONE
highlight NvimTreeNormal guibg=NONE ctermbg=NONE
highlight NvimTreeSeparator guibg=NONE ctermbg=NONE

" Optional: disable background completely
set background=dark
]]

