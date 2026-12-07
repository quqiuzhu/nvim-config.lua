# Plugins

本文件列出本配置启用的全部插件。**第一节**是插件清单（按模块分组）；**第二节**起对每个插件逐一说明其
**用途 / 配置方式 / 快捷键 / 命令**。

阅读约定：

- 插件在 [lua/main.lua](../lua/main.lua) 的模块列表中按模块启用；每个模块是 `lua/` 下的一个文件，
  统一实现 `new / plugins / config / mapping` 接口。
- 默认 leader 键为 `\`（见 [lua/common/option.lua](../lua/common/option.lua)）。
- 标记 *(panel)* 的快捷键**仅在对应插件窗口内**生效。
- 「按需加载」说明 lazy.nvim 何时载入该插件：`event`（事件）、`cmd`（命令）、`keys`（按键）、
  `ft`（文件类型）或 `VeryLazy`（启动后延迟）。
- 「传递依赖」指该插件并非由模块直接声明，而是被其他插件依赖而安装。

## 一、插件清单

| Module           | Plugin                                    | Stars     | Description                                   |
| ---------------- | ----------------------------------------- | --------- | --------------------------------------------- |
| core.manager     | [folke/lazy.nvim][50]                     | ![][1050] | plugin manager                                |
| ide.autocomplete | [neovim/nvim-lspconfig][1]                | ![][1001] | configurations for LSP client                 |
| ide.autocomplete | [williamboman/mason.nvim][2]              | ![][1002] | manager for LSP, DAP, linters, formatters     |
| ide.autocomplete | [williamboman/mason-lspconfig.nvim][41]   | ![][1041] | use lspconfig with mason.nvim                 |
| ide.autocomplete | [hrsh7th/nvim-cmp][37]                    | ![][1037] | completion engine for LSP/buffer/path sources |
| ide.autocomplete | [hrsh7th/cmp-nvim-lsp][38]                | ![][1038] | nvim-cmp source for neovim builtin LSP client |
| ide.autocomplete | [hrsh7th/cmp-buffer][39]                  | ![][1039] | nvim-cmp source for buffer words              |
| ide.autocomplete | [hrsh7th/cmp-path][40]                    | ![][1040] | nvim-cmp source for path                      |
| ide.autocomplete | [L3MON4D3/LuaSnip][48]                    | ![][1048] | snippet engine                                |
| ide.autocomplete | [saadparwaiz1/cmp_luasnip][49]            | ![][1049] | nvim-cmp source for LuaSnip                   |
| ide.autocomplete | [ray-x/lsp_signature.nvim][43]            | ![][1043] | complete function parameters                  |
| ide.lint         | [mfussenegger/nvim-lint][36]              | ![][1036] | modern async linting with better performance  |
| ide.lint         | [mason-tool-installer.nvim][35]           | ![][1035] | Install and upgrade linters & formatters      |
| ide.git          | [f-person/git-blame.nvim][3]              | ![][1003] | show git blame information in line            |
| ide.git          | [lewis6991/gitsigns.nvim][53]             | ![][1053] | git status signs in the sign column           |
| ide.format       | [stevearc/conform.nvim][4]                | ![][1004] | modern formatter with better performance      |
| ide.debug        | [mfussenegger/nvim-dap][5]                | ![][1005] | Debug Adapter Protocol client                 |
| ide.debug        | [jay-babu/mason-nvim-dap.nvim][6]         | ![][1006] | install & manage debuggers with Mason         |
| ide.debug        | [rcarriga/nvim-dap-ui][7]                 | ![][1007] | A UI for nvim-dap                             |
| ide.debug        | [jbyuki/one-small-step-for-vimkind][8]    | ![][1008] | Debug adapter for Neovim plugins              |
| ide.debug        | [nvim-neotest/nvim-nio][52]               | ![][1052] | async IO library (nvim-dap dependency)        |
| ide.comment      | [numToStr/Comment.nvim][9]                | ![][1009] | modern and performant comment plugin          |
| editor.enhance   | [folke/which-key.nvim][54]                | ![][1054] | popup of available keybindings                |
| editor.enhance   | [echasnovski/mini.icons][55]              | ![][1055] | icon provider (preferred by which-key)        |
| editor.enhance   | [kevinhwang91/nvim-hlslens][10]           | ![][1010] | better serarch highlighting                   |
| editor.enhance   | [andyg/leap.nvim][11]                     | ![][1011] | modern motion plugin, successor to lightspeed |
| editor.enhance   | [karb94/neoscroll.nvim][12]               | ![][1012] | smooth scrolling                              |
| editor.enhance   | [windwp/nvim-autopairs][13]               | ![][1013] | autopairs                                     |
| editor.enhance   | [fedepujol/move.nvim][14]                 | ![][1014] | move lines and selections up and down         |
| editor.enhance   | [folke/persistence.nvim][15]              | ![][1015] | session management with buffer restoration    |
| editor.tmux      | [numToStr/Navigator.nvim][18]             | ![][1018] | navigate between neovim splits and tmux panes |
| editor.translate | [uga-rosa/translate.nvim][19]             | ![][1019] | modern Lua-based translation plugin           |
| ui.theme         | [nvim-treesitter/nvim-treesitter][20]     | ![][1020] | config for highlighting of languages          |
| ui.theme         | [navarasu/onedark.nvim][22]               | ![][1022] | A dark neovim colorscheme                     |
| ui.theme         | [folke/tokyonight.nvim][44]               | ![][1044] | A dark neovim colorscheme                     |
| ui.theme         | [catppuccin/nvim][45]                     | ![][1045] | A dark neovim colorscheme                     |
| ui.theme         | [rebelot/kanagawa.nvim][46]               | ![][1046] | A dark neovim colorscheme                     |
| ui.theme         | [ellisonleao/gruvbox.nvim][47]            | ![][1047] | A dark neovim colorscheme                     |
| ui.theme         | [NvChad/nvim-colorizer.lua][23]           | ![][1023] | modern colorizer with active maintenance      |
| ui.theme         | [RRethy/vim-illuminate][24]               | ![][1024] | intelligent highlighting of word under cursor |
| ui.explorer      | [nvim-tree/nvim-tree.lua][25]             | ![][1025] | file explorer                                 |
| ui.explorer      | [nvim-tree/nvim-web-devicons][26]         | ![][1026] | common icons                                  |
| ui.dashboard     | [goolord/alpha-nvim][27]                  | ![][1027] | modern and customizable start screen          |
| ui.outline       | [stevearc/aerial.nvim][28]                | ![][1028] | modern symbol outline with LSP + Treesitter   |
| ui.finder        | [nvim-telescope/telescope.nvim][29]       | ![][1029] | highly extendable fuzzy finder over lists     |
| ui.finder        | [nvim-lua/plenary.nvim][51]               | ![][1051] | Lua functions library (telescope dependency)  |
| ui.quickfix      | [folke/trouble.nvim][31]                  | ![][1031] | quickfix and location list                    |
| ui.statusbar     | [nvim-lualine/lualine.nvim][32]           | ![][1032] | statusline                                    |
| ui.tab           | [akinsho/bufferline.nvim][33]             | ![][1033] | buffer/tab line                               |

## 二、插件详解

### core.manager — 插件管理

配置：[lua/common/manager.lua](../lua/common/manager.lua)

#### [folke/lazy.nvim][50]

- **用途**：插件管理器，负责引导安装、按需加载与锁文件（`lazy-lock.json`）。
- **配置方式**：`manager:_set_package_manager_config()` 在缺省时自动 clone 到
  `<stdpath(data)>/lazy/lazy.nvim`；`load_plugins()` 汇总各模块 `plugins()` 返回值后交给
  `require('lazy').setup()`。关闭 LuaRocks（`rocks = {enabled = false}`），git 地址可用
  `NVIM_GIT_URL_FORMAT` 指定镜像。
- **命令**：`:Lazy`（管理面板）、`:Lazy sync` / `:Lazy update`、`:Lazy log`、`:Lazy restore`、
  `:Lazy profile`、`:LazyHealth`。

### ide.autocomplete — LSP、补全与诊断

配置：[lua/ide/autocomplete.lua](../lua/ide/autocomplete.lua)

#### [neovim/nvim-lspconfig][1]

- **用途**：内置 LSP 客户端的服务器配置集合。
- **配置方式**：`setup_lsp()` 中通过 `vim.lsp.config(server, cfg)` + `vim.lsp.enable(server)`
  （Neovim 0.11+ 新 API）启用 `mason-lspconfig` 检测到的服务器；可用
  `vim.g.lsp_server_configs[server]` 覆盖单个服务器的配置。
- **快捷键**（LSP attach 到缓冲区后生效）：

| 键位                                  | 动作                      |
| ------------------------------------- | ------------------------- |
| `gD`                                  | 跳转声明                  |
| `gd`                                  | 跳转定义                  |
| `gi`                                  | 跳转实现                  |
| `gr`                                  | 列出引用                  |
| `K`                                   | 悬浮文档                  |
| `<C-k>`                               | 函数签名帮助              |
| `<Space>D`                            | 跳转类型定义              |
| `<Space>rn`                           | 重命名符号                |
| `<Space>ca`                           | 代码动作                  |
| `<Space>wa` / `<Space>wr` / `<Space>wl` | 工作区目录 添加 / 移除 / 列出 |

- **命令**：`:checkhealth vim.lsp`。

#### [williamboman/mason.nvim][2]

- **用途**：LSP / DAP / linter / formatter 的包管理器。
- **配置方式**：`setup_lsp()` 内 `require('mason').setup({ui = {...}})`。
- **命令**：`:Mason`（管理界面）、`:MasonInstall <pkg>`、`:MasonUninstall <pkg>`、
  `:MasonUpdate`、`:MasonLog`。

#### [williamboman/mason-lspconfig.nvim][41]

- **用途**：把 mason 安装的服务器桥接到 lspconfig。
- **配置方式**：`ensure_installed` 声明默认安装的服务器：`lua_ls`、`pyright`、`clangd`、`gopls`、
  `rust_analyzer`、`ts_ls`、`jsonls`、`html`、`cssls`、`yamlls`、`dockerls`、`marksman`、`texlab`、
  `jdtls`。依赖 [nvim-lspconfig][1]。
- **命令**：无（由 mason 与 lspconfig 提供操作入口）。

#### [hrsh7th/nvim-cmp][37]

- **用途**：补全引擎。
- **配置方式**：`cmp.setup{}`；补全来源按优先级为 `nvim_lsp → luasnip → path → buffer`，
  片段展开交给 LuaSnip。
- **快捷键**（insert / select 模式）：

| 键位                  | 动作                                   |
| --------------------- | -------------------------------------- |
| `<C-Space>`           | 手动触发补全                           |
| `<Tab>` / `<S-Tab>`   | 选择下一项 / 上一项（或跳转片段）       |
| `<CR>`                | 确认补全（Replace）                    |
| `<C-d>` / `<C-f>`     | 向上 / 向下滚动补全文档                 |

#### [saadparwaiz1/cmp_luasnip][49] 与 [L3MON4D3/LuaSnip][48]

- **用途**：LuaSnip 片段引擎，以及 nvim-cmp 的片段来源。
- **配置方式**：随 nvim-cmp 一同加载，无额外选项。

#### [hrsh7th/cmp-nvim-lsp][38] / [hrsh7th/cmp-buffer][39] / [hrsh7th/cmp-path][40]

- **用途**：nvim-cmp 的三个数据源：LSP、当前缓冲区单词、文件路径。
- **配置方式**：仅作为 `sources` 注册，无需额外配置。

#### [ray-x/lsp_signature.nvim][43]

- **用途**：输入函数调用时实时显示参数签名。
- **配置方式**：`require('lsp_signature').setup({})`；也可用 `<C-k>` 手动触发签名帮助。

> **诊断（Neovim 内置 `vim.diagnostic`，非插件）**
>
> - **配置方式**：`lsp:config()` 中关闭行内标记 —— `virtual_text = false`、`signs = false`、
>   `underline = false`，保留诊断数据、仅静音视觉噪音；lint 结果复用同一套诊断 UI。
> - **快捷键**：`<Space>e` 当前行浮窗、`[d` / `]d` 上一个 / 下一个诊断、`<Space>q` 发送到
>   location list。

### ide.format — 代码格式化

配置：[lua/ide/format.lua](../lua/ide/format.lua)

#### [stevearc/conform.nvim][4]

- **用途**：格式化器调度（按文件类型选择格式化器，支持 fallback）。
- **配置方式**：`setup()` 中 `formatters_by_ft` 指定各文件类型的格式化器；自定义 `lua-format`
  与 `prettier` 参数；**默认关闭保存时自动格式化**。按需加载：`event = 'BufWritePre'`、
  `cmd = 'ConformInfo'`、`keys = <Leader>f`。
- **快捷键**：`<Leader>f` 格式化当前缓冲区（visual 模式格式化选区）。
- **命令**：`:ConformInfo`（查看当前缓冲区可用格式化器）、`:Format`。
- **外部依赖**：`lua-format`、`prettier`、`clang-format`、`rustfmt`、`goimports`、`black`、`isort`
  （由 mason-tool-installer 安装）。

### ide.lint — 异步代码检查

配置：[lua/ide/lint.lua](../lua/ide/lint.lua)

#### [mfussenegger/nvim-lint][36]

- **用途**：异步 lint，不阻塞编辑。
- **配置方式**：`base` 表按文件类型列出候选 linter，启动时按可执行文件是否存在进行过滤；
  通过 `BufEnter` / `BufWritePost` / `InsertLeave` 自动触发 `lint.try_lint()`。按需加载：
  `event = {BufReadPre, BufNewFile}`。
- **命令**：`:lua require('lint').try_lint()`。
- **外部依赖**：`luacheck`、`flake8`、`mypy`、`eslint_d`、`golangci-lint`、`shellcheck`、
  `markdownlint`、`yamllint`、`hadolint`、`stylelint`、`cpplint`。

#### [WhoIsSethDaniel/mason-tool-installer.nvim][35]

- **用途**：声明式安装 linter / formatter。
- **配置方式**：`ensure_installed` 列出工具；`auto_update = false`、`run_on_start = false`
  （**不在启动时安装**，避免拖慢启动/刷屏）。
- **命令**：`:MasonToolsInstall`、`:MasonToolsUpdate`、`:MasonToolsClean`。

### ide.comment — 注释

配置：[lua/ide/comment.lua](../lua/ide/comment.lua)

#### [numToStr/Comment.nvim][9]

- **用途**：快速（取消）注释行 / 块。
- **配置方式**：`require('Comment').setup({padding = true, sticky = true, ...})`。按需加载：
  `event = {BufReadPre, BufNewFile}` + `keys`。
- **快捷键**：

| 键位              | 模式            | 动作                     |
| ----------------- | --------------- | ------------------------ |
| `gcc` / `gbc`     | n               | 切换当前行 / 块注释       |
| `gc` / `gb`       | n, o            | 行 / 块注释 operator      |
| `gc` / `gb`       | x               | 对选区行 / 块注释         |
| `gco` / `gcO` / `gcA` | n           | 在下方 / 上方 / 行尾添加注释 |

### ide.git — Git（刻意保持轻量）

配置：[lua/ide/git.lua](../lua/ide/git.lua)

> **设计原则**：只做「状态显示」，不在编辑器内集成暂存 / 提交等重操作；提交等仍走 `git` 命令行。

#### [f-person/git-blame.nvim][3]

- **用途**：按行显示 blame 信息。
- **配置方式**：`init` 中通过 `gitblame_ignored_filetypes` 排除 `NvimTree` / `Startify` / `Outline`
  缓冲区。
- **命令**：`:GitBlameToggle`、`:GitBlameOpenCommitURL`、`:GitBlameOpenFileURL`、
  `:GitBlameCopyCommitURL`、`:GitBlameEnable` / `:GitBlameDisable` 等。

#### [lewis6991/gitsigns.nvim][53]

- **用途**：在 signcolumn 中标记新增 / 修改 / 删除的行。
- **配置方式**：仅设置 `signs`（`+` / `~` / `_` / `‾`），**不注册任何暂存 / 重置 / 提交键位**；
  按需加载：`event = {BufReadPre, BufNewFile}`。
- **命令**：`:Gitsigns`（如 `:Gitsigns diffthis`、`:Gitsigns toggle_current_line_blame`、
  `:Gitsigns blame_line`），可选使用，本配置未绑定键位。

### ide.debug — 调试

配置：[lua/ide/debug.lua](../lua/ide/debug.lua)

#### [mfussenegger/nvim-dap][5]

- **用途**：调试适配协议（DAP）客户端核心。
- **配置方式**：核心插件；UI 与 mason 集成作为其依赖。按需加载由 `keys` 触发。
- **快捷键**：`<F5>` 启动 / 继续、`<F1>` 步入、`<F2>` 步过、`<F3>` 步出、`<Leader>b` 切换断点、
  `<Leader>B` 设置条件断点。
- **命令**：`:DapContinue`、`:DapToggleBreakpoint`、`:DapStepOver`、`:DapStepInto`、`:DapStepOut`、
  `:DapTerminate`、`:DapToggleRepl`、`:DapEval` 等。

#### [rcarriga/nvim-dap-ui][7]

- **用途**：调试界面（作用域变量、断点、调用栈、watch、REPL/console）。
- **配置方式**：`setup_ui()` 定义布局 —— 左侧 40 列放 `scopes` / `breakpoints` / `stacks` /
  `watches`，底部 25% 放 `repl` / `console`。依赖 nvim-dap、[nvim-nio][52]。
- **快捷键**：`<Leader>du` 切换调试 UI。
- **命令**：`:DapUI open|close|toggle|float|elements|eval`。

#### [jay-babu/mason-nvim-dap.nvim][6]

- **用途**：用 mason 安装与配置调试器。
- **配置方式**：`ensure_installed` 列出调试器（`python`、`delve`、`js`、`codelldb`、`javadbg`、
  `cppdbg`、`kotlin`、`php`），`automatic_installation = true`。
- **命令**：无（借助 `:Mason` 管理）。

#### [jbyuki/one-small-step-for-vimkind][8]

- **用途**：调试 Neovim 运行时的 Lua（`nlua` 适配器）。
- **配置方式**：`setup_lua_debug()` 注册 `nlua` 适配器与 attach 配置；按需加载：`ft = 'lua'`。
- **命令**：`:lua require('osv').launch({port = 8086})`。

#### [nvim-neotest/nvim-nio][52]

- **用途**：异步 I/O 库。
- **配置方式**：**传递依赖**（nvim-dap / nvim-dap-ui 依赖），无需直接配置。

### ui.terminal — 内建终端

配置：[lua/ui/terminal.lua](../lua/ui/terminal.lua)

- 不引入任何插件，仅设置终端模式键位：`<Esc>` 退出终端模式（映射为 `<C-\><C-n>`）。

### ui.explorer — 文件树

配置：[lua/ui/explorer.lua](../lua/ui/explorer.lua)

#### [nvim-tree/nvim-tree.lua][25]

- **用途**：文件浏览器。
- **配置方式**：`setup()` 中的 `on_attach` 定义面板键位；宽度按屏幕自适应（≥200 列用 48，
  否则 40）；`VimEnter` 自动打开；当文件树是最后一个窗口时自动退出 Neovim。
- **快捷键**（全局）：`<C-n>` 切换、`<C-r>` 刷新、`<Tab>` 切换窗口。
- **快捷键** *(panel)*：`<CR>` / `l` / `o` 打开，`a` / `N` 新建，`d` 删除，`D` 移入回收站，
  `r` 重命名，`c` / `x` / `p` 复制 / 剪切 / 粘贴，`y` / `Y` / `gy` 复制 名称 / 相对路径 / 绝对路径，
  `h` 折叠，`-` 上级目录，`S` 搜索，`f` / `F` 过滤，`H` / `I` 切换 dotfile / gitignore 过滤，
  `[c` / `]c` 上一个 / 下一个 git 变更，`q` / `g?` 关闭 / 帮助。
- **命令**：`:NvimTreeToggle`、`:NvimTreeOpen`、`:NvimTreeClose`、`:NvimTreeFocus`、
  `:NvimTreeRefresh`、`:NvimTreeFindFile`、`:NvimTreeCollapse`。
- **依赖**：[nvim-tree/nvim-web-devicons][26]、bufferline。

#### [nvim-tree/nvim-web-devicons][26]

- **用途**：文件类型图标。
- **配置方式**：被文件树、状态栏、标签栏共用的基础依赖。

### ui.finder — 模糊查找

配置：[lua/ui/finder.lua](../lua/ui/finder.lua)

#### [nvim-telescope/telescope.nvim][29]

- **用途**：模糊查找器（文件、内容、键位、命令等），底层使用 ripgrep。
- **配置方式**：`setup()` 定义默认布局与外观；键位通过 `common.mapping` 注册。依赖
  [nvim-lua/plenary.nvim][51]。
- **快捷键**：`ff` 查找文件、`<C-p>` / `fg` 全项目内容搜索、`fk` 键位、`fc` 命令、`fm` man 手册、
  `fa` 自动命令、`fh` 帮助标签。
- **快捷键** *(panel)*：`<C-n>` / `<C-p>` 上下移动，`<CR>` 选择，`<C-x>` / `<C-v>` / `<C-t>`
  分屏 / 垂直分屏 / 新标签打开，`<C-u>` / `<C-d>` 滚动预览，`<Esc>` 关闭。
- **命令**：`:Telescope find_files|live_grep|keymaps|commands|man_pages|autocommands|help_tags`。
- **外部依赖**：`rg`（ripgrep）。

#### [nvim-lua/plenary.nvim][51]

- **用途**：通用 Lua 函数库。
- **配置方式**：**传递依赖**（telescope 依赖），无需直接配置。

### ui.theme — 主题、语法高亮与视觉元素

配置：[lua/ui/theme.lua](../lua/ui/theme.lua)

#### [nvim-treesitter/nvim-treesitter][20]

- **用途**：语法解析与语法高亮。
- **配置方式**：使用 `main` 分支；`install(selected)` 安装解析器列表；`FileType` 时以
  `pcall(vim.treesitter.start)` 显式开启高亮；`lazy = false, priority = 900`（启动期加载）。
- **命令**：`:TSInstall <lang>`、`:TSUpdate`、`:TSUninstall <lang>`、`:TSInstallInfo`。
- **外部依赖**：`tree-sitter` CLI（≥0.26.1）与 C 编译器。

#### 配色方案（onedark / tokyonight / catppuccin / kanagawa / gruvbox）

| 插件                                    | 加载方式                                                |
| --------------------------------------- | ------------------------------------------------------- |
| [navarasu/onedark.nvim][22]             | 默认配色，`lazy = false, priority = 1000`，启动时加载    |
| [folke/tokyonight.nvim][44]             | `lazy = true`，按需加载                                 |
| [catppuccin/nvim][45]                   | `lazy = true`，按需加载                                 |
| [rebelot/kanagawa.nvim][46]             | `lazy = true`，按需加载                                 |
| [ellisonleao/gruvbox.nvim][47]          | `lazy = true`，按需加载                                 |

- **配置方式**：`setup_onedark()` 加载默认主题；其余配色由 lazy.nvim 的 `ColorSchemePre`
  钩子在执行 `:colorscheme` 时自动载入，不占用启动时间。
- **命令**：`:colorscheme <name>`（如 `:colorscheme tokyonight`、`:colorscheme gruvbox`）。

#### [NvChad/nvim-colorizer.lua][23]

- **用途**：内联渲染颜色值（hex / rgb / hsl / css / 颜色名等）。
- **配置方式**：`setup_colorizer()`；Tailwind 关闭，虚拟文本使用 `■`。按需加载：
  `event = {BufReadPre, BufNewFile}`。
- **命令**：`:ColorizerToggle`、`:ColorizerAttachToBuffer`、`:ColorizerDetachFromBuffer`、
  `:ColorizerReloadAllBuffers`。

#### [RRethy/vim-illuminate][24]

- **用途**：高亮光标下符号的其他出现位置。
- **配置方式**：`setup_illuminate()`；providers 顺序为 `lsp → treesitter → regex`。按需加载：
  `event = {BufReadPost, BufNewFile}` + `keys`。
- **快捷键**：`]]` 下一个引用、`[[` 上一个引用。

### ui.outline — 符号大纲

配置：[lua/ui/outline.lua](../lua/ui/outline.lua)

#### [stevearc/aerial.nvim][28]

- **用途**：符号大纲（LSP + Treesitter 双后端）。
- **配置方式**：`config()`；backend 顺序为 `treesitter → lsp → markdown → man`；`filter_kind`
  限定展示的符号类型。按需加载：`event = 'VeryLazy'` + `keys = <Leader>a`。
- **快捷键**：`<Leader>a` 切换大纲；*(panel)* `<CR>` / `<C-v>` / `<C-s>` 跳转 / 垂直 / 水平分屏，
  `o` / `l` / `h` 折叠展开，`{` / `}` / `[[` / `]]` 上一个 / 下一个符号，`q` 关闭。
- **命令**：`:AerialToggle[!]`、`:AerialOpen`、`:AerialClose`、`:AerialNext`、`:AerialPrev`、
  `:AerialNavToggle`。
- **依赖**：nvim-treesitter、[nvim-web-devicons][26]。

### ui.quickfix — 诊断 / 引用聚合

配置：[lua/ui/quickfix.lua](../lua/ui/quickfix.lua)

#### [folke/trouble.nvim][31]

- **用途**：把诊断、LSP 引用、location / quickfix 列表聚合到统一的列表窗口（v3 API）。
- **配置方式**：`t.setup{}`（底部窗口、高度 16、`focus = true`）；使用 v3 的显式命令切换具体视图。
  依赖 [nvim-web-devicons][26]。
- **快捷键**：`<Leader>xx` / `<Leader>xw` 工作区诊断、`<Leader>xd` 当前缓冲区诊断、
  `<Leader>xl` location list、`<Leader>xq` quickfix、`gR` LSP 引用。
- **命令**：`:Trouble <mode> toggle`（如 `:Trouble diagnostics toggle`、`:Trouble loclist toggle`、
  `:Trouble qflist toggle`、`:Trouble lsp_references toggle`）。

### ui.statusbar — 状态栏

配置：[lua/ui/statusbar.lua](../lua/ui/statusbar.lua)

#### [nvim-lualine/lualine.nvim][32]

- **用途**：状态栏（Eviline 风格）。
- **配置方式**：自定义配色与组件 —— 左侧：模式 / 文件大小 / 文件名 / 行列 / 进度 / 诊断 /
  LSP 客户端；右侧：编码 / 文件格式 / 分支 / diff。依赖 [nvim-web-devicons][26]。
- **快捷键**：无。

### ui.tab — 缓冲区标签栏

配置：[lua/ui/tab.lua](../lua/ui/tab.lua)

#### [akinsho/bufferline.nvim][33]

- **用途**：顶部缓冲区 / 标签栏。
- **配置方式**：`setup()`（`buffers` 模式、序号、为 NvimTree / Outline 设置偏移标题）。依赖
  [nvim-web-devicons][26]、[nvim-colorizer.lua][23]。
- **快捷键**：`<Leader>0`–`<Leader>9` 按序号切换缓冲区；`<Leader>ml` / `<Leader>mh` 右移 / 左移；
  `<Leader>dp` 选择并关闭；`<Leader>dh` / `<Leader>dl` 关闭左 / 右侧缓冲区。
- **命令**：`:BufferLinePick`、`:BufferLinePickClose`、`:BufferLineCloseLeft`、
  `:BufferLineCloseRight`、`:BufferLineCloseOthers`、`:BufferLineMoveNext`、`:BufferLineMovePrev`、
  `:BufferLineCycleNext`、`:BufferLineCyclePrev`、`:BufferLineGoToBuffer`。

### ui.dashboard — 启动页

配置：[lua/ui/dashboard.lua](../lua/ui/dashboard.lua) 与 [lua/ui/startify.lua](../lua/ui/startify.lua)

#### [goolord/alpha-nvim][27]

- **用途**：启动仪表盘。
- **配置方式**：按需加载：`event = 'VimEnter'`；header 由 [cowsay.lua](../lua/ui/cowsay.lua)
  随机生成，整体布局取自 `startify.lua`（MRU 当前目录、快捷按钮等）。
- **快捷键**：仪表盘按钮 `e` 新建文件、`q` 退出、数字键打开 MRU 文件。
- **命令**：`:Alpha`、`:AlphaRedraw`、`:AlphaRemap`。
- **依赖**：[nvim-web-devicons][26]（图标）。

### editor.enhance — 编辑增强

配置：[lua/editor/enhance.lua](../lua/editor/enhance.lua)

#### [folke/which-key.nvim][54]

- **用途**：按下前缀键（leader / space 等）后弹出可用快捷键提示，便于记忆与发现。
- **配置方式**：`setup_whichkey()` 中 `wk.setup({})` 使用默认外观；`wk.add({...})` 使用
  **v3 新 spec**（数组形式，`group` / `desc` 字段）为已有键位注册**分组名与说明**
  （实际键位由各模块定义，which-key 自动发现）。按需加载：`event = 'VeryLazy'`。
- **注册的分组**：
  - `<leader>` → `f` 格式化、`t`/`w` 翻译、`l` 清除高亮、`a` 大纲、`b`/`B` 断点、
    `d` 调试/关缓冲区、`x` Trouble、`m` 移动缓冲区、`q` 会话。
  - `<space>` → `rn` 重命名、`ca` 代码动作、`D` 类型定义、`e` 行诊断、`q` 发送 loclist、
    `w` 工作区目录。
- **命令**：`:WhichKey`（手动弹出）、`:WhichKey <prefix>`（查看指定前缀，如 `:WhichKey \`）、
  `:WhichKey!`（查看所有）、`:WhichKeyTrace`、`:WhichKeyTree`。
- **依赖**：[echasnovski/mini.icons][55]（which-key 优先使用的图标提供方）。

#### [echasnovski/mini.icons][55]

- **用途**：图标提供方，被 which-key 优先用于显示分组图标（也可作为 `nvim-web-devicons`
  的替代品，本配置仍保留 `nvim-web-devicons` 供 nvim-tree / lualine / bufferline 使用）。
- **配置方式**：作为 which-key 的 `dependencies`，通过 `opts = {}` 让 lazy.nvim 自动调用
  `require('mini.icons').setup({})`，无额外配置。

#### [kevinhwang91/nvim-hlslens][10]

- **用途**：搜索命中高亮与计数。
- **配置方式**：`setup_search()` 重映射 `n` / `N` / `*` / `#` / `g*` / `g#`，并在其后调用
  `hlslens.start()`。按需加载：`event = 'SearchWrapped'` + `keys`。
- **快捷键**：`n` / `N` / `*` / `#` / `g*` / `g#` 搜索后显示透镜高亮；`<Leader>l` 清除高亮（`:noh`）。

#### [andyg/leap.nvim][11]

- **用途**：带标签的快速跳转（lightspeed 的继任者）。
- **配置方式**：`setup_motion()`；注意仓库已迁移至 Codeberg
  （`https://codeberg.org/andyg/leap.nvim.git`），配置项由 `special_keys` 更名为 `keys`。
  按需加载：`event = 'VeryLazy'` + `keys`。
- **快捷键**：`s` 向前、`S` 向后、`gs` 跨窗口；跳转中 `<Enter>` / `;` 下一个目标、
  `<Tab>` / `,` 上一个目标、`<Space>` / `<Tab>` 切换分组。

#### [karb94/neoscroll.nvim][12]

- **用途**：平滑滚动动画。
- **配置方式**：`setup_scroll()` 定义滚动键位与时长。按需加载：`event = 'VeryLazy'`。
- **快捷键**：`<C-u>` / `<C-d>`、`<C-b>` / `<C-f>`、`<C-y>` / `<C-e>`、`zt` / `zz` / `zb`。

#### [windwp/nvim-autopairs][13]

- **用途**：自动补全括号 / 引号。
- **配置方式**：`setup_autopairs()`；在 `TelescopePrompt` 中禁用。按需加载：`event = 'InsertEnter'`。
- **快捷键**：由插件自动处理，无自定义键位。

#### [fedepujol/move.nvim][14]

- **用途**：移动行 / 选区。
- **配置方式**：`setup_move()` 注册 visual 模式键位；通过 `keys` 按需加载。
- **快捷键**（visual）：`<C-j>` / `<C-k>` 下移 / 上移，`<C-h>` / `<C-l>` 左移 / 右移。
- **命令**：`:MoveBlock`、`:MoveHBlock`。

#### [folke/persistence.nvim][15]

- **用途**：会话保存与恢复。
- **配置方式**：`setup_persistence()`；`VimLeavePre` 时自动保存（`save_empty = false`）。
  按需加载：`event = 'BufReadPre'` + `keys`。
- **快捷键**：`<Leader>qs` 保存、`<Leader>ql` 加载、`<Leader>qd` 停止。

### editor.tmux — 与 tmux 窗格互跳

配置：[lua/editor/tmux.lua](../lua/editor/tmux.lua)

#### [numToStr/Navigator.nvim][18]

- **用途**：在 Neovim 分屏与 tmux 窗格之间无缝切换。
- **配置方式**：`Navigator.setup({auto_save = 'current', disable_on_zoom = true})`。
- **快捷键**：`<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` 左 / 下 / 上 / 右。
- **命令**：`require('Navigator').left()/down()/up()/right()`。

### editor.translate — 翻译

配置：[lua/editor/translate.lua](../lua/editor/translate.lua)

#### [uga-rosa/translate.nvim][19]

- **用途**：文本翻译。
- **配置方式**：`setup()`，默认引擎 `translate_shell`，输出到命令行下的 split；通过 `cmd = 'Translate'`
  与 `keys` 按需加载。
- **快捷键**：`<Leader>t` 翻译到命令行、`<Leader>w` 翻译到分屏窗口（normal / visual）。
- **命令**：`:Translate <engine> <target>`。
- **外部依赖**：`translate-shell`（命令 `trans`）。

## 附：外部依赖一览

除插件仓库外，以下**命令行工具**需要在系统中可执行（由 mason-tool-installer 或手动安装）：

| 类别       | 工具                                                                                            |
| ---------- | ----------------------------------------------------------------------------------------------- |
| 查找 / 搜索 | `rg`（ripgrep）                                                                                 |
| 格式化      | `lua-format`、`prettier`、`clang-format`、`rustfmt`、`goimports`、`black`、`isort`              |
| 代码检查    | `luacheck`、`flake8`、`mypy`、`eslint_d`、`golangci-lint`、`shellcheck`、`markdownlint`、`yamllint`、`hadolint`、`stylelint`、`cpplint` |
| 语法解析    | `tree-sitter`（≥0.26.1）+ C 编译器                                                              |
| 翻译        | `translate-shell`（`trans`）                                                                    |

详见 [docs/DEPENDENCIES.md](DEPENDENCIES.md)。

[1]: https://github.com/neovim/nvim-lspconfig
[2]: https://github.com/williamboman/mason.nvim
[3]: https://github.com/f-person/git-blame.nvim
[4]: https://github.com/stevearc/conform.nvim
[5]: https://github.com/mfussenegger/nvim-dap
[6]: https://github.com/jay-babu/mason-nvim-dap.nvim
[7]: https://github.com/rcarriga/nvim-dap-ui
[8]: https://github.com/jbyuki/one-small-step-for-vimkind
[9]: https://github.com/numToStr/Comment.nvim
[10]: https://github.com/kevinhwang91/nvim-hlslens
[11]: https://codeberg.org/andyg/leap.nvim
[12]: https://github.com/karb94/neoscroll.nvim
[13]: https://github.com/windwp/nvim-autopairs
[14]: https://github.com/fedepujol/move.nvim
[15]: https://github.com/folke/persistence.nvim
[18]: https://github.com/numToStr/Navigator.nvim
[19]: https://github.com/uga-rosa/translate.nvim
[20]: https://github.com/nvim-treesitter/nvim-treesitter
[22]: https://github.com/navarasu/onedark.nvim
[23]: https://github.com/NvChad/nvim-colorizer.lua
[24]: https://github.com/RRethy/vim-illuminate
[25]: https://github.com/nvim-tree/nvim-tree.lua
[26]: https://github.com/nvim-tree/nvim-web-devicons
[27]: https://github.com/goolord/alpha-nvim
[28]: https://github.com/stevearc/aerial.nvim
[29]: https://github.com/nvim-telescope/telescope.nvim
[31]: https://github.com/folke/trouble.nvim
[32]: https://github.com/nvim-lualine/lualine.nvim
[33]: https://github.com/akinsho/bufferline.nvim
[35]: https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim
[36]: https://github.com/mfussenegger/nvim-lint
[37]: https://github.com/hrsh7th/nvim-cmp
[38]: https://github.com/hrsh7th/cmp-nvim-lsp
[39]: https://github.com/hrsh7th/cmp-buffer
[40]: https://github.com/hrsh7th/cmp-path
[41]: https://github.com/williamboman/mason-lspconfig.nvim
[43]: https://github.com/ray-x/lsp_signature.nvim
[44]: https://github.com/folke/tokyonight.nvim
[45]: https://github.com/catppuccin/nvim
[46]: https://github.com/rebelot/kanagawa.nvim
[47]: https://github.com/ellisonleao/gruvbox.nvim
[48]: https://github.com/L3MON4D3/LuaSnip
[49]: https://github.com/saadparwaiz1/cmp_luasnip
[50]: https://github.com/folke/lazy.nvim
[51]: https://github.com/nvim-lua/plenary.nvim
[52]: https://github.com/nvim-neotest/nvim-nio
[53]: https://github.com/lewis6991/gitsigns.nvim
[54]: https://github.com/folke/which-key.nvim
[55]: https://github.com/echasnovski/mini.icons
[1001]: https://img.shields.io/github/stars/neovim/nvim-lspconfig
[1002]: https://img.shields.io/github/stars/williamboman/mason.nvim
[1003]: https://img.shields.io/github/stars/f-person/git-blame.nvim
[1004]: https://img.shields.io/github/stars/stevearc/conform.nvim
[1005]: https://img.shields.io/github/stars/mfussenegger/nvim-dap
[1006]: https://img.shields.io/github/stars/jay-babu/mason-nvim-dap.nvim
[1007]: https://img.shields.io/github/stars/rcarriga/nvim-dap-ui
[1008]: https://img.shields.io/github/stars/jbyuki/one-small-step-for-vimkind
[1009]: https://img.shields.io/github/stars/numToStr/Comment.nvim
[1010]: https://img.shields.io/github/stars/kevinhwang91/nvim-hlslens
[1011]: https://codeberg.org/andyg/leap.nvim/badges/stars.svg
[1012]: https://img.shields.io/github/stars/karb94/neoscroll.nvim
[1013]: https://img.shields.io/github/stars/windwp/nvim-autopairs
[1014]: https://img.shields.io/github/stars/fedepujol/move.nvim
[1015]: https://img.shields.io/github/stars/folke/persistence.nvim
[1018]: https://img.shields.io/github/stars/numToStr/Navigator.nvim
[1019]: https://img.shields.io/github/stars/uga-rosa/translate.nvim
[1020]: https://img.shields.io/github/stars/nvim-treesitter/nvim-treesitter
[1022]: https://img.shields.io/github/stars/navarasu/onedark.nvim
[1023]: https://img.shields.io/github/stars/NvChad/nvim-colorizer.lua
[1024]: https://img.shields.io/github/stars/RRethy/vim-illuminate
[1025]: https://img.shields.io/github/stars/nvim-tree/nvim-tree.lua
[1026]: https://img.shields.io/github/stars/nvim-tree/nvim-web-devicons
[1027]: https://img.shields.io/github/stars/goolord/alpha-nvim
[1028]: https://img.shields.io/github/stars/stevearc/aerial.nvim
[1029]: https://img.shields.io/github/stars/nvim-telescope/telescope.nvim
[1031]: https://img.shields.io/github/stars/folke/trouble.nvim
[1032]: https://img.shields.io/github/stars/nvim-lualine/lualine.nvim
[1033]: https://img.shields.io/github/stars/akinsho/bufferline.nvim
[1035]: https://img.shields.io/github/stars/WhoIsSethDaniel/mason-tool-installer.nvim
[1036]: https://img.shields.io/github/stars/mfussenegger/nvim-lint
[1037]: https://img.shields.io/github/stars/hrsh7th/nvim-cmp
[1038]: https://img.shields.io/github/stars/hrsh7th/cmp-nvim-lsp
[1039]: https://img.shields.io/github/stars/hrsh7th/cmp-buffer
[1040]: https://img.shields.io/github/stars/hrsh7th/cmp-path
[1041]: https://img.shields.io/github/stars/williamboman/mason-lspconfig.nvim
[1043]: https://img.shields.io/github/stars/ray-x/lsp_signature.nvim
[1044]: https://img.shields.io/github/stars/folke/tokyonight.nvim
[1045]: https://img.shields.io/github/stars/catppuccin/nvim
[1046]: https://img.shields.io/github/stars/rebelot/kanagawa.nvim
[1047]: https://img.shields.io/github/stars/ellisonleao/gruvbox.nvim
[1048]: https://img.shields.io/github/stars/L3MON4D3/LuaSnip
[1049]: https://img.shields.io/github/stars/saadparwaiz1/cmp_luasnip
[1050]: https://img.shields.io/github/stars/folke/lazy.nvim
[1051]: https://img.shields.io/github/stars/nvim-lua/plenary.nvim
[1052]: https://img.shields.io/github/stars/nvim-neotest/nvim-nio
[1053]: https://img.shields.io/github/stars/lewis6991/gitsigns.nvim
[1054]: https://img.shields.io/github/stars/folke/which-key.nvim
[1055]: https://img.shields.io/github/stars/echasnovski/mini.icons
