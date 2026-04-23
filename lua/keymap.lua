local M = {}

vim.g.mapleader = ' '

function M.map(mode, lhs, rhs, desc, opts)
  opts = vim.tbl_extend("force", {
    noremap = true,
    silent = true,
    desc = desc,
  }, opts or {})

  vim.keymap.set(mode, lhs, rhs, opts)
end

function M.apply(mappings)
  for _, group in pairs(mappings) do
    for _, m in ipairs(group) do
      local mode, lhs, rhs, desc, opts =
        m[1], m[2], m[3], m[4], m[5]

      M.map(mode, lhs, rhs, desc, opts)
    end
  end
end

return M

