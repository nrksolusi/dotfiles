-- helpers/plugins.lua
local function normalize(list)
  local plugins = {}
  for _, item in ipairs(list) do
    local p = {}

    if type(item) == "string" then
      p.src = "https://github.com/" .. item
    elseif type(item) == "table" and item.src then
      p = item
      if not p.src:match("^https?://") then
        p.src = "https://github.com/" .. p.src
      end
    end

    table.insert(plugins, p)

    if p.run then
      vim.defer_fn(function()
        vim.fn.system(p.run)
      end, 10)
    end
  end
  return plugins
end


local function run_build(plugin)
  if plugin.build then
    local path = vim.fn.stdpath("data") .. "/site/pack/deps/start/" .. plugin.name

    if vim.fn.isdirectory(path) == 1 then
      local cmd = "cd " .. path .. " && " .. plugin.build
      print("Running build for " .. plugin.name .. ": " .. cmd)
      os.execute(cmd)
    end
  end
end

-- Just write repos as strings
local plugin_list = normalize({
  -- LSP / Treesitter
  "neovim/nvim-lspconfig",
  "nvim-treesitter/nvim-treesitter",

  -- Completion
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-nvim-lua",
  "saadparwaiz1/cmp_luasnip",
  "hrsh7th/cmp-path",
  { src = "L3MON4D3/LuaSnip", run = "make install_jsregexp" },
  "rafamadriz/friendly-snippets",

  -- Golang
  "ray-x/go.nvim",
  "ray-x/guihua.lua",

  -- Additional
  "windwp/nvim-autopairs",

  -- Telescope
  "nvim-lua/plenary.nvim",
  "nvim-telescope/telescope.nvim",

  -- File Explorer
  "nvim-tree/nvim-tree.lua",
  "nvim-tree/nvim-web-devicons",

  -- Autopairs
  "windwp/nvim-autopairs",

  -- Mason
  "mason-org/mason.nvim",

  -- -- Java
  "mfussenegger/nvim-jdtls",
  "mfussenegger/nvim-dap",

  -- Colorscheme
  "catppuccin/nvim",

  -- AI
  "supermaven-inc/supermaven-nvim",
})

-- Automatically register when required
vim.pack.add(plugin_list)

for _, plugin in ipairs(plugin_list) do
  plugin.name = plugin.src:match(".+/(.+)$")
  run_build(plugin)
end

return plugin_list
