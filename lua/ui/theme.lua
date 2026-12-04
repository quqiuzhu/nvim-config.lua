-- https://github.com/glepnir/zephyr-nvim
-- https://github.com/norcalli/nvim-colorizer.lua
-- https://github.com/yamatsum/nvim-cursorline
-- https://github.com/nvim-treesitter/nvim-treesitter
-- https://github.com/RRethy/nvim-treesitter-textsubjects
local function setup_treesitter()
    -- 1. 定义要安装的语言
    local selected = {
        'c',
        'cpp',
        'python',
        'java',
        'go',
        'rust',
        'ruby',
        'javascript',
        -- 'swift', -- swift 语法需要 tree-sitter CLI 生成解析器; 未安装该工具时保持注释, 否则每次启动都会告警
        'tsx',
        'typescript',
        'lua',
        'gitignore',
        'make',
        'scss',
        'sql',
        'solidity',
        'svelte',
        'verilog',
        'yaml',
        'toml',
        'vim',
        'vimdoc',
        'query',
        'json',
        'cmake',
        'scala',
        'proto'
    }
    -- 2. 兼容两代 nvim-treesitter 分支
    -- 传统 master 分支(本项目已锁定该分支): 使用 nvim-treesitter.configs.setup(),
    --   支持 ensure_installed, 解析器用系统 cc/clang 本地编译, 无需安装 tree-sitter CLI。
    -- 新版 main 分支: 没有 configs 模块, 使用 require('nvim-treesitter').install() 安装解析器,
    --   高亮默认全局开启, 但编译解析器依赖 tree-sitter CLI。
    local ok_configs, configs = pcall(require, 'nvim-treesitter.configs')
    if ok_configs then
        configs.setup({
            ensure_installed = selected,
            highlight = {enable = true, additional_vim_regex_highlighting = false}
        })
    else
        local ok_ts, ts = pcall(require, 'nvim-treesitter')
        if ok_ts and ts.install then
            ts.install(selected)
        end
    end
end

local function setup_colorizer()
    require('colorizer').setup({
        filetypes = { '*' },
        user_default_options = {
            RGB = true, -- #RGB hex codes
            RRGGBB = true, -- #RRGGBB hex codes
            names = true, -- "Name" codes like Blue or blue
            RRGGBBAA = false, -- #RRGGBBAA hex codes
            AARRGGBB = false, -- 0xAARRGGBB hex codes
            rgb_fn = true, -- CSS rgb() and rgba() functions
            hsl_fn = true, -- CSS hsl() and hsla() functions
            css = true, -- Enable all CSS features: rgb_fn, hsl_fn, names, RGB, RRGGBB
            css_fn = true, -- Enable all CSS *functions*: rgb_fn, hsl_fn
            mode = 'background', -- Set the display mode.
            tailwind = false,
            sass = { enable = false },
            virtualtext = '■',
        },
        buftypes = {},
    })
end

local function setup_illuminate()
    require('illuminate').configure({
        providers = {
            'lsp',
            'treesitter',
            'regex',
        },
        delay = 120,
        filetype_overrides = {},
        filetypes_denylist = {
            'dirvish',
            'fugitive',
            'alpha',
            'NvimTree',
            'lazy',
            'neogitstatus',
            'Trouble',
            'lir',
            'Outline',
            'spectre_panel',
            'toggleterm',
            'DressingSelect',
            'TelescopePrompt',
        },
        filetypes_allowlist = {},
        modes_denylist = {},
        modes_allowlist = {},
        providers_regex_syntax_denylist = {},
        providers_regex_syntax_allowlist = {},
        under_cursor = true,
        large_file_cutoff = nil,
        large_file_overrides = nil,
        min_count_to_highlight = 1,
    })
end

local function setup_onedark()
    require('onedark').setup()
    require('onedark').load()
end

local theme = {}
theme.__index = theme

function theme:new()
    local o = {}
    setmetatable(o, {__index = self})
    return o
end

-- supported colorschemes:
-- colorscheme onedark
-- colorscheme tokyonight " tokyonight-night, tokyonight-storm, tokyonight-day, tokyonight-moon
-- colorscheme catppuccin " catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha
-- colorscheme kanagawa " kanagawa-wave, kanagawa-dragon, kanagawa-lotus
-- colorscheme gruvbox
function theme:plugins()
    return {
        {
            'nvim-treesitter/nvim-treesitter',
            -- 锁定 master 分支: 提供 nvim-treesitter.configs, 且用系统 cc/clang 编译解析器,
            -- 不依赖 tree-sitter CLI。若想改用 main 分支(新特性), 需先安装 tree-sitter 命令行工具。
            branch = 'master',
            build = ':TSUpdate',
            lazy = false,
            priority = 900,
            config = setup_treesitter,
        },
        {
            'navarasu/onedark.nvim',
            lazy = false,
            priority = 1000,
            config = setup_onedark,
        },
        {
            'folke/tokyonight.nvim',
            lazy = false,
            priority = 1000,
            opts = {},
        },
        {
            'catppuccin/nvim',
            name = 'catppuccin',
            lazy = false,
            priority = 1000,
        },
        {
            'rebelot/kanagawa.nvim',
            lazy = false,
            priority = 1000,
        },
        {
            'ellisonleao/gruvbox.nvim',
            lazy = false,
            priority = 1000,
        },
        {
            'NvChad/nvim-colorizer.lua',
            event = { 'BufReadPre', 'BufNewFile' },
            config = setup_colorizer,
        },
        {
            'RRethy/vim-illuminate',
            event = { 'BufReadPost', 'BufNewFile' },
            config = setup_illuminate,
            keys = {
                { ']]', function() require('illuminate').goto_next_reference(false) end, desc = 'Next Reference' },
                { '[[', function() require('illuminate').goto_prev_reference(false) end, desc = 'Prev Reference' },
            },
        },
    }
end

function theme:config() end

function theme:mapping() end

return theme
