-- --- @diagnostic disable-next-line: missing-fields
-- require('tokyonight').setup({
--   style = 'night',
--   transparent = false,
--   terminal_colors = true,
-- })
-- vim.cmd.colorscheme("tokyonight")


require('kanagawa').setup({})
vim.cmd("colorscheme kanagawa-wave")

-- vim.o.background = 'dark'
-- local c = require('vscode.colors').get_colors()
-- require('vscode').setup({
--     -- Alternatively set style in setup
--     -- style = 'light'
--
--     -- Enable transparent background
--     transparent = false,
--
--     -- Enable italic comment
--     italic_comments = true,
--
--     -- Enable italic inlay type hints
--     italic_inlayhints = true,
--
--     -- Underline `@markup.link.*` variants
--     underline_links = true,
--
--     -- Disable nvim-tree background color
--     disable_nvimtree_bg = true,
--
--     -- Apply theme colors to terminal
--     terminal_colors = true,
--
--     -- Override palette colors (see ./lua/vscode/colors.lua and "Palette" below).
--     -- This replaces every use of that palette color, not one highlight group.
--     color_overrides = {
--         d_gray_70 = '#FFFFFF', -- dark theme line numbers, fold column, borders, ...
--     },
--
--     -- Override highlight groups (see ./lua/vscode/theme.lua)
--     group_overrides = {
--         -- this supports the same val table as vim.api.nvim_set_hl
--         -- use colors from this colorscheme by requiring vscode.colors!
--         Cursor = { fg=c.d_blue_20, bg=c.d_green_70, bold=true },
--     }
-- })
-- -- require('vscode').load()
--
-- -- load the theme without affecting devicon colors.
-- vim.cmd.colorscheme "vscode"

