-- Telescope configuration for fuzzy finding
local telescope = require("telescope")
local actions = require("telescope.actions")

local function map(mode, lhs, rhs, desc, opts)
  opts = opts or {}
  opts.desc = desc
  opts.noremap = true
  vim.keymap.set(mode, lhs, rhs, opts)
end

local function map_silent(mode, lhs, rhs, desc)
  map(mode, lhs, rhs, desc, { silent = true })
end

map_silent('n', '<leader>ff', ':Telescope find_files<cr>', 'Find files')
map_silent('n', '<leader>fg', ':Telescope live_grep<cr>', 'Find words')
map_silent('n', '<leader>fb', ':Telescope buffers<cr>', 'Buffer lists')

telescope.setup({
  defaults = {
    prompt_prefix = " $ ",
    selection_caret = "> ",
    path_display = { "truncate" },
    file_ignore_patterns = { "node_modules", ".git/" },
    mappings = {
      i = {
        ["<C-n>"] = actions.cycle_history_next,
        ["<C-p>"] = actions.cycle_history_prev,
        ["<C-j>"] = actions.move_selection_next,
        ["<C-k>"] = actions.move_selection_previous,
        ["<C-c>"] = actions.close,
        ["<Down>"] = actions.move_selection_next,
        ["<Up>"] = actions.move_selection_previous,
        ["<CR>"] = actions.select_default,
        ["<C-x>"] = actions.select_horizontal,
        ["<C-v>"] = actions.select_vertical,
        ["<C-t>"] = actions.select_tab,
        ["<C-u>"] = actions.preview_scrolling_up,
        ["<C-d>"] = actions.preview_scrolling_down,
      },
      n = {
        ["<esc>"] = actions.close,
        ["<CR>"] = actions.select_default,
        ["<C-x>"] = actions.select_horizontal,
        ["<C-v>"] = actions.select_vertical,
        ["<C-t>"] = actions.select_tab,
        ["j"] = actions.move_selection_next,
        ["k"] = actions.move_selection_previous,
        ["H"] = actions.move_to_top,
        ["M"] = actions.move_to_middle,
        ["L"] = actions.move_to_bottom,
        ["<C-u>"] = actions.preview_scrolling_up,
        ["<C-d>"] = actions.preview_scrolling_down,
      },
    },
  },
  pickers = {
    find_files = {
      theme = "dropdown",
      previewer = true,
    },
    buffers = {
      theme = "dropdown",
      previewer = false,
    },
  },
})

