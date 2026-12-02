vim.filetype.add({
    extension = {
        styx = 'styx',
        rml = 'ramiel',
    },
})
vim.treesitter.language.register('rust', 'ramiel')

-- ===== opt =====
-- line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- indents
vim.opt.tabstop = 4     -- overwritten for some filetypes

vim.opt.softtabstop = 0 -- 0 means "use tabstop"
vim.opt.shiftwidth = 0
vim.opt.expandtab = true

-- wordwrap settings
-- vim.opt.wrap = true/false -- filetype specific
vim.opt.linebreak = true
vim.opt.breakindent = true
vim.opt.breakindentopt = 'sbr'
vim.opt.showbreak = ' '

-- search
vim.opt.incsearch = true
vim.opt.ignorecase = true -- unsure

vim.opt.termguicolors = true

vim.opt.scrolloff = 1
vim.opt.signcolumn = 'yes' -- or 'number'

vim.opt.colorcolumn = "100"

-- whitespace visuals
vim.opt.list = true
vim.opt.listchars:append({
    tab = '>-',
    trail = '⋅',
})

vim.opt.undofile = true

vim.opt.winborder = 'rounded'

-- ===============

vim.g.mapleader = ' '

vim.keymap.set({ 'n', 'i', 'v' }, '<C-s>', vim.cmd.write, { desc = 'Save' })
vim.keymap.set('i', '<C-v>', '<C-r>+')

vim.keymap.set('n', 'j', 'gj')
vim.keymap.set('n', 'k', 'gk')
vim.keymap.set('n', 'gj', 'j')
vim.keymap.set('n', 'gk', 'k')

vim.keymap.set('', '<C-d>', '10jzz')
vim.keymap.set('', '<C-u>', '10kzz')
vim.keymap.set('', '<C-f>', '10j')
vim.keymap.set('', '<C-b>', '10k')

vim.keymap.set('n', '<ESC>', vim.cmd.nohlsearch)

vim.keymap.set('n', '<leader>n', vim.cmd.tabnew, { desc = 'Tab New' })
vim.keymap.set('n', '<leader>q', vim.cmd.tabclose, { desc = 'Tab Close' })
vim.keymap.set('n', '<leader>j', vim.cmd.tabnext, { desc = 'Tab Next' })
vim.keymap.set('n', '<leader>k', vim.cmd.tabprev, { desc = 'Tab Prev' })
vim.keymap.set('n', '<leader>J', function() vim.cmd.tabmove('-1') end, { desc = 'Tab Move Left' })
vim.keymap.set('n', '<leader>K', function() vim.cmd.tabmove('+1') end, { desc = 'Tab Move Right' })

vim.keymap.set({ 'n', 'v' }, '<leader>s', function()
    local pat = vim.fn.input('pattern: ')
    vim.cmd.normal({ 'zq/' .. vim.fn.escape(pat, '/') .. vim.keycode('<CR>'), bang = true })
    vim.bo.follow = true
end, { desc = 'Multicursor Pattern' })

-- normal mode alt keybind
-- all_modes but without 'c'
vim.keymap.set({ 'n', 'i', 'x', 's', 'o', 't' }, "<C-'>", '<Esc>', { remap = true })
-- Unfortunately remapping to Esc doesn't work while in the command line, as that will execute the
-- command instead of just cancelling it. Hence we need to map to C-c in that case.
vim.keymap.set('c', "<C-'>", '<C-c>')
-- particularly useful when in term mode
vim.keymap.set('t', '<C-\'>', function() vim.cmd('stopinsert') end)

require('plugins')

require('lsp')
require('neovide')
require('sublime')
require('terminal')
require('treesitter')

require('colorscheme')
