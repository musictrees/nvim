require('telescope').setup({})
require('telescope').load_extension('fzf')

-- mappings
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files)

-- edit neovim files
vim.keymap.set('n', '<leader>fn', function ()
  builtin.find_files {
    cwd = vim.fn.stdpath("config")
  }
end)

-- f search
vim.keymap.set('n', '<leader>fg', builtin.live_grep)

-- f buffers
vim.keymap.set('n', '<leader>fb', builtin.buffers)

-- f help
vim.keymap.set('n', '<leader>fh', builtin.help_tags)

