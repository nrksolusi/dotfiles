local lsp = vim.lsp

lsp.enable({
  "lua_ls",
  "gopls",
  "ts_ls",
  "jdtls",
  "pyright"
})

lsp.config("lua_ls", {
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

lsp.inlay_hint.enable(true)
vim.diagnostic.config({
  virtual_text = true,
})

require('venv-selector').setup()
local km = require('keymap')
local mappings = {
  lsp = {
    { 'n', '<leader>la', vim.lsp.buf.code_action,                                 'Code Action' },
    { 'n', '<leader>lr', vim.lsp.buf.rename,                                      'Rename under cursor' },
    { 'n', '<leader>ld', ":lua vim.diagnostic.open_float(0, {scope='line'})<CR>", 'Diagnostic under cursor' },
  },
  virtual_env = {
    { 'n', '<leader>lv', ":VenvSelect<cr>", 'Select virtual env' },
  },
}
km.apply(mappings)
