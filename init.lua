vim.g.mapleader = "\x1b" -- This represents the 'Escape' sequence often used for Alt
-- OR more commonly, users map leader to a character and use Alt combinations manually.


require("config.lazy")


local builtin = require("telescope.builtin")

--Ctrl+keys
vim.keymap.set('n','<C-p>',builtin.find_files,{})
vim.keymap.set('n','<C-g>',builtin.live_grep,{})

--Alt+keys
vim.keymap.set('n', '<M-Q>', ':q!<CR>', {})
vim.keymap.set('n', '<M-W>', ':wq!<CR>', {})

vim.opt.tabstop = 2      -- A visual tab is 4 columns wide
vim.opt.softtabstop = 2  -- See below
vim.opt.shiftwidth = 2   -- Indents will have 4 spaces
vim.opt.expandtab = true -- Expand tab to spaces


-- Auto-start clangd for C/C++ files
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'c', 'cpp' },
  callback = function()
    vim.lsp.start({
      name = 'clangd',
      cmd = { 'clangd', '--background-index' },
      root_dir = vim.fs.dirname(vim.fs.find({'.git', 'compile_commands.json'}, { upward = true })[1]),
      -- Connects Blink.cmp to the LSP
      capabilities = require('blink.cmp').get_lsp_capabilities()
    })
  end,
})


