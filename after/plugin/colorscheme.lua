vim.cmd [[
  try
    colorscheme catppuccin-macchiato
  catch /^Vim\%((\a\+)\)\=E185/
    colorscheme default
  endtry
]]
