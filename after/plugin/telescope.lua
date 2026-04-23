local telescope = require('telescope')
local actions = require('telescope.actions')

local km = require('keymap')
local mappings = {
  telescope = {
    { 'n', '<leader>ff', ':Telescope find_files<cr>', 'Find files' },
    { 'n', '<leader>fg', ':Telescope live_grep<cr>', 'Find words' },
    { 'n', '<leader>fb', ':Telescope buffers<cr>', 'Buffer lists' },
  },
}
km.apply(mappings)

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
    buffers = {
      theme = "dropdown",
      previewer = true,
    },
  },
})
