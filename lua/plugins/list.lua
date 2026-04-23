return {
  -- LSP / Treesitter
  "neovim/nvim-lspconfig",
  {
    src = "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate"
  },

  -- Virtual Environment
  "linux-cultist/venv-selector.nvim",

  -- Explorer
  "nvim-tree/nvim-tree.lua",
  "nvim-tree/nvim-web-devicons",

  -- Completion
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-nvim-lua",
  "saadparwaiz1/cmp_luasnip",
  "hrsh7th/cmp-path",
  {
    src = "L3MON4D3/LuaSnip",
    build = "make install_jsregexp"
  },
  "rafamadriz/friendly-snippets",

  -- Go
  "ray-x/go.nvim",
  "ray-x/guihua.lua",

  -- Telescope
  "nvim-lua/plenary.nvim",
  "nvim-telescope/telescope.nvim",

  -- Utility
  "windwp/nvim-autopairs",
  "mason-org/mason.nvim",

  -- Java / Debug
  "mfussenegger/nvim-jdtls",
  "mfussenegger/nvim-dap",

  -- Colorscheme
  "catppuccin/nvim",

  -- AI
  "supermaven-inc/supermaven-nvim",
}
