-- OR more commonly, users map leader to a character and use Alt combinations manually.


require("config.lazy")


local builtin = require("telescope.builtin")

--Ctrl+keys
vim.keymap.set('n','<C-p>',builtin.find_files,{})
vim.keymap.set('n','<C-g>',builtin.live_grep,{})
vim.keymap.set('n','<C-t>',':tabnew|:terminal<CR>',{})

--Alt+keys
vim.keymap.set('n', '<M-Q>', ':q!<CR>', {})
vim.keymap.set('n', '<M-W>', ':wq!<CR>', {})

vim.opt.tabstop = 2      -- A visual tab is 4 columns wide
vim.opt.softtabstop = 2  -- See below
vim.opt.shiftwidth = 2   -- Indents will have 4 spaces
vim.opt.expandtab = true -- Expand tab to spaces
vim.opt.number = true          -- Shows the absolute line number
vim.opt.relativenumber = true  -- Shows distance from cursor (Hybrid mode)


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

vim.g.clipboard = {
  name = 'termux-api',
  copy = {
    ['+'] = 'termux-clipboard-set',
    ['*'] = 'termux-clipboard-set',
  },
  paste = {
    ['+'] = 'termux-clipboard-get',
    ['*'] = 'termux-clipboard-get',
  },
  cache_enabled = 0,
}

-- Use the '+' register (system clipboard) by default for all yanks
vim.opt.clipboard = 'unnamedplus'


