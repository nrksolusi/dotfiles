vim.lsp.enable({
  "lua_ls",
  "gopls",
  "ts_ls",
  "jdtls"
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
    },
    Luau = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = {
          [vim.fn.expand("$VIMRUNTIME/lua")] = true,
          [vim.fn.stdpath("config") .. "/lua"] = true,
        },
      },
    },
  },
})

local function map(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  opts.noremap = true
  vim.keymap.set(mode, lhs, rhs, opts)
end

local function map_silent(mode, lhs, rhs, desc)
  map(mode, lhs, rhs, desc, { silent = true })
end

map_silent('n', '<leader>la', vim.lsp.buf.code_action, 'Code Action')
map_silent('n', '<leader>lr', vim.lsp.buf.rename, 'Rename under cursor')
map_silent('n', '<leader>ld', ":lua vim.diagnostic.open_float(0, {scope='line'})<CR>", 'Diagnostic under cursor')

vim.lsp.inlay_hint.enable(true)
vim.diagnostic.config({
  virtual_text = true,
})
