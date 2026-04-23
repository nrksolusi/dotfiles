local keymap = require('keymap')

local n = 'n'
local i = 'i'
local v = 'v'
local t = 't'

local mappings = {
  file = {
    { n, '<C-s>',     ':w<CR>',              'Save file' },
    { i, '<C-s>',     '<Esc>:w<CR>a',        'Save file (insert)' },
    { n, '<leader>w', ':update<CR>',         'Save file' },
    { n, '<leader>q', ':quit<CR>',           'Quit' },
    { n, '<leader>e', ':NvimTreeToggle<CR>', 'Netrw Open' },
  },

  window = {
    { n, '<C-h>', '<C-w>h', 'Move left window' },
    { n, '<C-j>', '<C-w>j', 'Move down window' },
    { n, '<C-k>', '<C-w>k', 'Move up window' },
    { n, '<C-l>', '<C-w>l', 'Move right window' },
  },

  resize = {
    { n, '<C-Up>',    ':resize -2<CR>',          'Resize up' },
    { n, '<C-Down>',  ':resize +2<CR>',          'Resize down' },
    { n, '<C-Left>',  ':vertical resize -2<CR>', 'Resize left' },
    { n, '<C-Right>', ':vertical resize +2<CR>', 'Resize right' },
  },

  edit = {
    { n, '<A-j>', ':m .+1<CR>==',     'Move line down' },
    { n, '<A-k>', ':m .-2<CR>==',     'Move line up' },
    { v, '<A-j>', ":m '>+1<CR>gv=gv", 'Move selection down' },
    { v, '<A-k>', ":m '<-2<CR>gv=gv", 'Move selection up' },
    { v, '<',     '<gv',              'Indent left' },
    { v, '>',     '>gv',              'Indent right' },
    { n, '<C-a>', 'ggVG',             'Select all' },
  },

  search = {
    {
      n,
      '<leader>fr',
      [[:%s/\<<C-r><C-w>\>//g<Left><Left>]],
      'Find and replace',
      { silent = false },
    },
    { n, '<Esc>', ':nohlsearch<CR>', 'Clear search highlight' },
  },

  toggle = {
    { n, '<leader>rn', ':set relativenumber!<CR>', 'Toggle relative number' },
    { n, '<leader>ss', ':set spell!<CR>',          'Toggle spell check' },
    { n, '<leader>sw', ':set wrap!<CR>',           'Toggle wrap' },
    { n, '<leader>sp', ':set paste!<CR>',          'Toggle paste mode' },
  },

  config = {
    { n, '<leader><leader>', ':so<CR>',                'Source nvim config' },
    { n, '<leader>rc',       ':Ex ~/.config/nvim<CR>', 'Open nvim config dir' },
  },

  terminal = {
    { n, '<leader>tt', ':split | terminal<CR>', 'Open terminal split' },
    { t, '<leader>q',  '<C-\\><C-n>',           'Exit terminal mode' },
  },
}

keymap.apply(mappings)
