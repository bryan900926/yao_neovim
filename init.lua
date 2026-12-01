vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.showmode = false

require("plugins.keymaps")
-- 1. BASIC SETTINGS
vim.api.nvim_set_hl(0, "LineNr", { fg = "#ffffff" })
vim.opt.number = true
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.clipboard:append("unnamedplus")
vim.wo.relativenumber = true 
vim.opt.autowriteall = true
vim.filetype.add(
    {
        extension = {
            tpp = 'cpp',
        },
    }
)

-- 2. BOOTSTRAP LAZY.NVIM
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 3. PLUGINS & CONFIGURATION
require("lazy").setup({
    { import = "plugins.tokyonight" },
    { import = "plugins.lsp"},
    { import = "plugins.lualine"},
    { import = "plugins.smear_cursor"},
    { import = "plugins.autocomplete"},
    { import = "plugins.telescope"},
    { import = "plugins.neotree"},
    { import = "plugins.formatting"},
    { import = "plugins.toggle_term"},
    { import = "plugins.autopairs"},
})

-- Set <Space> as your leader key (skip if you already have one set)
vim.g.mapleader = " "

local builtin = require('telescope.builtin')

vim.keymap.set('n', '<leader>t', vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })

-- Find files by name (<Space> + f + f)
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })

-- Search text inside files (<Space> + f + g)
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })

-- Search open buffers (<Space> + f + b)
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })

