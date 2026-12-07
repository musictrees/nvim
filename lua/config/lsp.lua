-- makes lsp know vim global variable on init.lua
require('lazydev').setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
  },
})

-- auto install lsp language servers
require('mason').setup()
require('mason-tool-installer').setup({
  ensure_installed = {
    'vtsls',
    'lua-language-server',
    'clangd',
    'rust-analyzer',
    'eslint-lsp',
    'tailwindcss-language-server',
    'css-lsp',
    'html-lsp',
    'json-lsp',
    -- formatters for conform
    'prettier',
    'stylua',
    'clang-format',
  },
})

require('mason-lspconfig').setup()

vim.api.nvim_create_autocmd('FileType', {
  callback = function() pcall(vim.treesitter.start) end,
})

------- improving lsp behavior -------
vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = false,
  update_in_insert = false
})

vim.opt.signcolumn = 'yes'

-- this makes the update only happens on esc while keeping the letters on the left side always rendered
local orig = vim.lsp.handlers['textDocument/publishDiagnostics']
local pending = {}

vim.lsp.handlers['textDocument/publishDiagnostics'] = function(err, result, ctx, config)
  if vim.fn.mode():sub(1, 1) == 'i' and result then
    pending[ctx.client_id .. ':' .. result.uri] = { err, result, ctx, config }
    return
  end
  return orig(err, result, ctx, config)
end

vim.api.nvim_create_autocmd('InsertLeave', {
  callback = function()
    for key, args in pairs(pending) do
      pending[key] = nil
      orig(args[1], args[2], args[3], args[4])
    end
  end,
})

-- use default lsp configurations from nvim-lspconfig
vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

