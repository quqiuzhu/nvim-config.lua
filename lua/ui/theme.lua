-- https://github.com/glepnir/zephyr-nvim
-- https://github.com/norcalli/nvim-colorizer.lua
-- https://github.com/yamatsum/nvim-cursorline
-- https://github.com/nvim-treesitter/nvim-treesitter
-- https://github.com/RRethy/nvim-treesitter-textsubjects
local function setup_treesitter()
    -- 1. 定义要安装的语言(解析器)
    local selected = {
        'c',
        'cpp',
        'python',
        'java',
        'go',
        'rust',
        'ruby',
        'javascript',
        -- 'swift', -- swift 解析器需要额外的生成步骤, 默认不启用
        'tsx',
        'typescript',
        'lua',
        'gitignore',
        'make',
        'scss',
        'sql',
        'solidity',
        'svelte',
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
    -- 2. 安装/更新解析器与查询(main 分支 API)。异步执行, 已安装时为 no-op。
    --    编译解析器依赖 tree-sitter CLI (>=0.26.1) 与 C 编译器。
    require('nvim-treesitter').install(selected)

    -- 3. main 分支不再自动开启高亮: 高亮改由 Neovim 内建提供, 需按 filetype 显式启动。
    --    对没有对应解析器的 filetype, vim.treesitter.start 会报错, 故用 pcall 静默忽略。
    vim.api.nvim_create_autocmd('FileType', {
        callback = function()
            pcall(vim.treesitter.start)
        end,
    })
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
            -- main 分支: 适配 Neovim 0.12 的官方推荐分支。master 分支已冻结,
            -- 其 query predicate 与 0.12 的 iter_matches 返回结构不兼容, 会导致 markdown 注入报错。
            -- 前置依赖: tree-sitter CLI (>=0.26.1) 与 C 编译器 (见 docs/DEPENDENCIES.md)。
            branch = 'main',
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
        -- 其余配色按需加载: lazy = true 时, 仅在执行 `:colorscheme <name>` 时由
        -- lazy.nvim 的 ColorSchemePre 钩子自动加载, 不占用启动时间。
        -- 当前使用的 onedark 保持 lazy = false 于启动阶段加载。
        {
            'folke/tokyonight.nvim',
            lazy = true,
            priority = 1000,
            opts = {},
        },
        {
            'catppuccin/nvim',
            name = 'catppuccin',
            lazy = true,
            priority = 1000,
        },
        {
            'rebelot/kanagawa.nvim',
            lazy = true,
            priority = 1000,
        },
        {
            'ellisonleao/gruvbox.nvim',
            lazy = true,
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
