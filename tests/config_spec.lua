-- 针对 lua/common/config.lua 的单元测试
local config = require('common.config')

describe('common.config', function()
    describe('global()', function()
        it('正确识别当前操作系统', function()
            local c = config:new():global()
            local sysname = vim.uv.os_uname().sysname
            assert.are.equal(sysname == 'Darwin', c.is_mac)
            assert.are.equal(sysname == 'Linux', c.is_linux)
            assert.are.equal(sysname == 'Windows', c.is_windows)
        end)

        it('按平台选择路径分隔符', function()
            local c = config:new():global()
            assert.are.equal(c.is_windows and '\\' or '/', c.path_sep)
        end)

        it('暴露 vim 的配置目录', function()
            local c = config:new():global()
            assert.are.equal(vim.fn.stdpath('config'), c.vim_path)
        end)

        it('data_dir 指向 <stdpath(data)>/site/', function()
            local c = config:new():global()
            assert.are.equal(vim.fn.stdpath('data') .. '/site/', c.data_dir)
        end)
    end)

    describe('set_options()', function()
        it('能设置全局选项', function()
            local old = vim.o.expandtab
            config:new():set_options({expandtab = not old})
            assert.are.equal(not old, vim.o.expandtab)
            vim.o.expandtab = old -- 还原，避免影响其它用例
        end)
    end)
end)
