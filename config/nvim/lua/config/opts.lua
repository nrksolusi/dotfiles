local opt = vim.opt

-- Line numbers and UI
opt.numberwidth = 1
opt.relativenumber = true
opt.signcolumn = "yes:1"
opt.cursorline = false -- disable active line background 
opt.showmode = false
opt.cmdheight = 1
opt.pumheight = 10
opt.scrolloff = 10
opt.sidescrolloff = 10
opt.wrap = false
opt.linebreak = true
opt.breakindent = true
opt.laststatus = 3

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.smarttab = true
opt.softtabstop = 2

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true

-- Behavior
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.updatetime = 250
opt.timeoutlen = 300
opt.hidden = true
opt.fileencoding = "utf-8"
opt.spelllang = "en_us"
opt.conceallevel = 0
opt.showtabline = 0

-- File handling
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.undodir = vim.fn.expand("~/.local/share/nvim/undodir")
opt.backspace = "indent,eol,start"
opt.foldmethod = "expr"
opt.foldexpr = "nvim_treesitter#foldexpr()"
opt.foldlevel = 99

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Completion
opt.completeopt = "menu,menuone,noselect"
opt.shortmess:append("c")

-- Performance
opt.redrawtime = 1500
opt.synmaxcol = 240
opt.lazyredraw = true

-- Misc
opt.iskeyword:append("-")
opt.guicursor = ""

