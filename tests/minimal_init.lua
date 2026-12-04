-- 最小初始化脚本：只加载被测代码与 plenary，不启动插件管理器/其它插件。
-- 用法：
--   nvim --headless --noplugin -u tests/minimal_init.lua \
--     -c "PlenaryBustedDirectory tests/ { minimal_init = 'tests/minimal_init.lua' }"

-- 定位仓库根目录（本文件位于 <repo>/tests/minimal_init.lua）
local this = debug.getinfo(1, 'S').source:sub(2)
local repo = vim.fn.fnamemodify(this, ':p:h:h')

-- 让 require('common.*') / require('ui.*') 等模块可被解析
vim.opt.runtimepath:prepend(repo)

-- plenary 依赖（lazy 默认安装目录），可用环境变量 PLENARY_DIR 覆盖
local plenary = os.getenv('PLENARY_DIR')
    or (vim.fn.stdpath('data') .. '/lazy/plenary.nvim')
if vim.fn.isdirectory(plenary) == 1 then
    vim.opt.runtimepath:prepend(plenary)
    vim.cmd('runtime! plugin/plenary.vim')
end

-- 与被测代码保持一致的前置设置
vim.g.mapleader = '\\'
vim.g.maplocalleader = '\\'
