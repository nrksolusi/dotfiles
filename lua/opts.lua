local o = vim.opt

local options = {
  ui = {
    numberwidth = 1,
    relativenumber = true,
    signcolumn = "yes:1",
    cursorline = false,
    showmode = false,
    cmdheight = 1,
    pumheight = 10,
    scrolloff = 10,
    sidescrolloff = 10,
    wrap = false,
    linebreak = true,
    breakindent = true,
    laststatus = 3,
    showtabline = 0,
  },

  indent = {
    tabstop = 2,
    shiftwidth = 2,
    softtabstop = 2,
    expandtab = true,
    autoindent = true,
    smartindent = true,
    smarttab = true,
  },

  search = {
    ignorecase = true,
    smartcase = true,
    hlsearch = false,
    incsearch = true,
  },

  behavior = {
    mouse = "a",
    clipboard = "unnamedplus",
    updatetime = 250,
    timeoutlen = 300,
    hidden = true,
    fileencoding = "utf-8",
    spelllang = "en_us",
    conceallevel = 0,
  },

  file = {
    backup = false,
    writebackup = false,
    swapfile = false,
    undofile = true,
    undodir = vim.fn.expand("~/.local/share/nvim/undodir"),
    backspace = "indent,eol,start",
  },

  folding = {
    foldmethod = "expr",
    foldexpr = "nvim_treesitter#foldexpr()",
    foldlevel = 99,
  },

  split = {
    splitbelow = true,
    splitright = true,
  },

  completion = {
    completeopt = { "menu", "menuone", "noselect" },
  },

  performance = {
    redrawtime = 1500,
    synmaxcol = 240,
    lazyredraw = true,
  },
}

for _, group in pairs(options) do
  for k, v in pairs(group) do
    o[k] = v
  end
end

-- post-ops
o.shortmess:append("c")
o.iskeyword:append("-")
o.guicursor = ""
