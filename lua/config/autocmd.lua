-- Create an autocmd group for executing files
local run_my_code = vim.api.nvim_create_augroup("RunMyCode", { clear = true })

local function code_runner(filetype, command)
  vim.api.nvim_create_autocmd("FileType", {
    group = run_my_code,
    pattern = filetype,
    callback = function(args)
      local run_command = (":w<CR>:split term://%s %%<CR>:resize 10<CR>"):format(command)

      vim.keymap.set("n", "<leader>R", run_command, {
        buffer = args.buf,
        desc = "Execute File",
        silent = true,
      })
    end,
  })
end

-- Define the commands for each filetype
code_runner("rust", "cargo run")
code_runner("javascript", "node")
code_runner("cpp", "g++ % -o %:r && ./%:r")
code_runner("c", "gcc % -o %:r && ./%:r")
code_runner("lua", "lua")
code_runner("python", "python3")
code_runner("sh", "bash")

-- terminal buffer without numbers
vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
  callback = function()
    vim.opt.number = false
    vim.opt.relativenumber = false
  end,
})

-- highlight text on yank
-- from BreadOnPenguins
vim.api.nvim_create_autocmd("TextYankPost", {
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({ timeout = 150 })
  end,
})

-- restore cursor pos on file open
-- from BreadOnPenguins
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local line = vim.fn.line("'\"")
    if line > 1 and line <= vim.fn.line("$") then
      vim.cmd("normal! g'\"")
    end
  end,
})

-- disable automatic comment on newline
-- from BreadOnPenguins
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- 2 spaces for lua indentation
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'lua',
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.expandtab = true
  end,
})

-- install or update treesitter when needed
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then vim.cmd.packadd('nvim-treesitter') end
      vim.cmd('TSUpdate')
    end
  end,
})
