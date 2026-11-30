require('nvim-treesitter').setup({
  ensure_installed = { 'lua', 'vim', 'vimdoc', 'query', 'javascript', 'typescript', 'tsx', 'c', 'cpp', },

  auto_install = true,

  highlight = {
    enable = true,
  }
})
