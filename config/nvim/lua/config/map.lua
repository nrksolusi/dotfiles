-- Set leader key to space
vim.g.mapleader = ' '

local function map(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  opts.noremap = true
  vim.keymap.set(mode, lhs, rhs, opts)
end

local function map_silent(mode, lhs, rhs, desc)
  map(mode, lhs, rhs, desc, { silent = true })
end

local function map_loud(mode, lhs, rhs, desc)
  map(mode, lhs, rhs, desc, { silent = false })
end

-- Save, quit, file explorer
map_silent('n', '<C-s>', ':w<CR>', 'Save file')
map_silent('i', '<C-s>', '<Esc>:w<CR>a', 'Save file in insert')
map_silent('n', '<leader>w', ':w<CR>', 'Save file')
map_silent('n', '<leader>q', ':q<CR>', 'Quit')
map_silent('n', '<leader>e', ':NvimTreeToggle<CR>', 'Netrw Open')

-- Window movement
map_silent('n', '<C-h>', '<C-w>h', 'Move to left window')
map_silent('n', '<C-j>', '<C-w>j', 'Move to below window')
map_silent('n', '<C-k>', '<C-w>k', 'Move to above window')
map_silent('n', '<C-l>', '<C-w>l', 'Move to right window')

-- Resize windows
map_silent('n', '<C-Up>', ':resize -2<CR>', 'Resize window up')
map_silent('n', '<C-Down>', ':resize +2<CR>', 'Resize window down')
map_silent('n', '<C-Left>', ':vertical resize -2<CR>', 'Resize window left')
map_silent('n', '<C-Right>', ':vertical resize +2<CR>', 'Resize window right')

-- Find and replace
map_loud('n', '<leader>fr', [[:%s/\<<C-r><C-w>\>//g<Left><Left>]], 'Find and replace')

-- Move lines
map_silent('n', '<A-j>', ':m .+1<CR>==', 'Move line down')
map_silent('n', '<A-k>', ':m .-2<CR>==', 'Move line up')
map_silent('v', '<A-j>', ":m '>+1<CR>gv=gv", 'Move selection down')
map_silent('v', '<A-k>', ":m '<-2<CR>gv=gv", 'Move selection up')

-- Stay in indent mode
map_silent('v', '<', '<gv', 'Indent left')
map_silent('v', '>', '>gv', 'Indent right')

-- Reload nvim config
map_silent('n', '<leader><leader>', ':so<CR>', 'Source nvim config')
map_silent('n', '<leader>rc', ':Ex ~/.config/nvim<CR>', 'Open nvim config dir')

-- Clear search highlight
map_silent('n', '<Esc>', ':nohlsearch<CR>', 'Clear search highlight')

-- Toggle relative line numbers
map_silent('n', '<leader>rn', ':set relativenumber!<CR>', 'Toggle relative number')

-- Toggle spell check
map_silent('n', '<leader>ss', ':set spell!<CR>', 'Toggle spell check')

-- Toggle wrap
map_silent('n', '<leader>sw', ':set wrap!<CR>', 'Toggle wrap')

-- Toggle paste mode
map_silent('n', '<leader>sp', ':set paste!<CR>', 'Toggle paste mode')

-- Open terminal in split
map_silent('n', '<leader>tt', ':split | terminal<CR>', 'Open terminal split')
map_silent('t', '<leader>q', '<C-\\><C-n>', 'Close terminal')

-- Select all
map_silent('n', '<C-a>', 'ggVG', 'Select all lines')

