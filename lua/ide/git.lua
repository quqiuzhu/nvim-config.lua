local git = {}
git.__index = git

function git:new()
    local o = {}
    setmetatable(o, {__index = self})
    return o
end

function git:plugins()
    return {
        {
            'f-person/git-blame.nvim',
            init = function() vim.g.gitblame_ignored_filetypes = {'NvimTree', 'Startify', 'Outline'} end
        },
        {
            -- 仅用于状态显示: 在 signcolumn 标记新增/修改/删除的行。
            -- 刻意不注册任何暂存/重置/提交键位, 提交等工作仍走 git 命令行。
            'lewis6991/gitsigns.nvim',
            event = { 'BufReadPre', 'BufNewFile' },
            opts = {
                signs = {
                    add = { text = '+' },
                    change = { text = '~' },
                    delete = { text = '_' },
                    topdelete = { text = '‾' },
                    changedelete = { text = '~' },
                },
            },
        },
    }
end

function git:config() end

function git:mapping() end

return git
