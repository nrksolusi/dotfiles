-- Autocommands for enhanced functionality
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- General settings
local general = augroup("General", { clear = true })

-- Highlight on yank
autocmd("TextYankPost", {
  group = general,
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
  end,
})

-- Remove whitespace on save
autocmd("BufWritePre", {
  group = general,
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

-- Auto resize splits
autocmd("VimResized", {
  group = general,
  pattern = "*",
  command = "tabdo wincmd =",
})

-- Don't auto comment new lines
autocmd("BufEnter", {
  group = general,
  pattern = "*",
  command = "set fo-=c fo-=r fo-=o",
})

-- Restore cursor position
autocmd("BufReadPost", {
  group = general,
  pattern = "*",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Close certain filetypes with q
autocmd("FileType", {
  group = general,
  pattern = { "qf", "help", "man", "lspinfo", "checkhealth" },
  callback = function()
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = true })
  end,
})

-- Reload if changed outside
autocmd("FocusGained", {
  group = general,
  pattern = "*",
  command = "checktime",
})

-- Create missing dir before saving
autocmd("BufWritePre", {
  group = general,
  pattern = "*",
  callback = function()
    local dir = vim.fn.expand("<afile>:p:h")
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})

-- Trim trailing newlines at EOF
autocmd("BufWritePre", {
  group = general,
  pattern = "*",
  callback = function()
    local lastline = vim.fn.line("$")
    while vim.fn.getline(lastline) == "" and lastline > 1 do
      vim.fn.deletebufline("%", lastline)
      lastline = lastline - 1
    end
  end,
})

-- Format on save
autocmd("LspAttach", {
  group = general,
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.supports_method("textDocument/formatting") then
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = format_group,
        buffer = args.buf,
        callback = function()
          vim.lsp.buf.format({ async = false }) -- or async = true if preferred
        end,
      })
    end
  end,
})
