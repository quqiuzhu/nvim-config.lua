-- https://github.com/folke/trouble.nvim
local function config()
    local ok, t = pcall(require, 'trouble')
    if not ok then return end
    t.setup({
        focus = true,
        auto_close = false,
        auto_open = false,
        auto_preview = true,
        indent_guides = true,
        win = {position = 'bottom', size = 16},
    })

    local opts = {silent = true, noremap = true}
    vim.keymap.set('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', opts)
    vim.keymap.set('n', '<leader>xw', '<cmd>Trouble diagnostics toggle<cr>', opts)
    vim.keymap.set('n', '<leader>xd', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', opts)
    vim.keymap.set('n', '<leader>xl', '<cmd>Trouble loclist toggle<cr>', opts)
    vim.keymap.set('n', '<leader>xq', '<cmd>Trouble qflist toggle<cr>', opts)
    vim.keymap.set('n', 'gR', '<cmd>Trouble lsp_references toggle<cr>', opts)
end

local quickfix = {}
quickfix.__index = quickfix

function quickfix:new()
    local o = {}
    setmetatable(o, {__index = self})
    return o
end

function quickfix:plugins()
    return {{
        'folke/trouble.nvim',
        dependencies = {'nvim-tree/nvim-web-devicons'},
        config = config,
    }}
end

function quickfix:config() end

function quickfix:mapping() end

return quickfix
