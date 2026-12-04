# Neovim 配置用户使用指南

## 简介

这是一个现代化的 Neovim 配置，专为提高编程效率而设计。配置继承自 SpaceVim 的使用习惯，
提供完整的 IDE 功能（补全、检查、格式化、调试、Git、模糊查找、符号大纲等），支持多种编程语言。

- 项目总览与设计思路见 [README.md](../README.md)
- 依赖分层与各平台安装命令见 [docs/DEPENDENCIES.md](DEPENDENCIES.md)
- 插件清单与升级记录见 [docs/PLUGINS.md](PLUGINS.md)

## 系统要求

- **Neovim**: 0.11 或更高版本（已在 0.12.x 上验证）
- **Git**：克隆仓库与拉取插件
- **curl + tar + C 编译器（clang/cc）**：编译 tree-sitter 解析器
- **tree-sitter CLI ≥ 0.26.1**：安装 tree-sitter 解析器（必须来自包管理器，不能用 npm）
- 其余 CLI 工具（`rg`、`fd`、`trash`、`tmux`、`translate-shell`）与语言工具链
  （Node.js / Python / Go / Rust / JDK）按需安装，详见 [DEPENDENCIES.md](DEPENDENCIES.md)

> 字体：建议安装支持图标的 [Nerd Fonts](https://www.nerdfonts.com/) 以正确显示图标。

## 安装指南

### 方法一：直接安装

1. **备份现有配置**（如果有）：

   ```bash
   mv ~/.config/nvim ~/.config/nvim.backup
   ```

2. **克隆配置并建立软链接**：

   ```bash
   git clone --recurse-submodules https://github.com/quqiuzhu/nvim-config.lua /your/path/nvim-config.lua
   ln -s /your/path/nvim-config.lua ~/.config/nvim
   ```

3. **启动 Neovim**：

   ```bash
   nvim
   ```

   首次启动会自动安装插件（lazy.nvim）。

4. **安装外部依赖**（可选，按需）：

   ```bash
   # macOS 示例
   brew install ripgrep fd trash tmux translate-shell make tree-sitter-cli
   ```

   完整清单与 Linux（apt / dnf / pacman）命令见 [DEPENDENCIES.md](DEPENDENCIES.md)。

### 方法二：Docker 环境（推荐用于试用）

```bash
git clone --recurse-submodules https://github.com/quqiuzhu/nvim-config.lua /path/to/nvim-config
cd /path/to/nvim-config
make build
make dev dir=/path/to/your/code
```

## 核心功能

### 1. 文件管理

#### 文件浏览器 (nvim-tree)

- **自动打开**：启动（`VimEnter`）时自动显示文件树；当文件树是最后一个窗口时自动退出 Neovim
- **Git 集成**：显示文件的 Git 状态
- **删除到回收站**：`D` 使用系统回收站命令 `trash`

#### 启动页面 (alpha-nvim)

- **最近文件**：显示当前目录下的最近文件（MRU）
- **快捷按钮**：`e` 新建文件，`q` 退出
- **随机标题**：每次启动随机一只 ASCII 动物 + 一句编程名言

#### 会话管理 (persistence.nvim)

- 退出时自动保存会话（`VimLeavePre`）
- `<Leader>qs` 保存、`<Leader>ql` 加载、`<Leader>qd` 停止

### 2. 代码编辑

#### 智能补全 (nvim-cmp + LSP)

- **语法感知**：基于 LSP 的智能补全
- **多源补全**：LSP、代码片段（LuaSnip）、文件路径、缓冲区内容
- **参数提示**：lsp_signature 显示函数签名

#### 语法高亮 (nvim-treesitter, `main` 分支)

- **精确高亮**：基于语法树的精确高亮（由 Neovim 内建高亮器渲染）
- 解析器在启动时按语言列表自动安装/更新

#### 编辑增强 (editor/enhance.lua)

- **自动配对**：autopairs 自动补全括号与引号
- **编码块移动**：可视模式下 `<C-j>`/`<C-k>`/`<C-h>`/`<C-l>` 移动选中块
- **快速跳转**：leap 用 `s`/`S`/`gs` 跳到目标位置
- **平滑滚动**：neoscroll 为常见滚动键提供动画
- **搜索高亮**：hlslens 高亮并计数所有匹配
- **同名符号高亮**：illuminate 高亮光标下单词的其他出现，`]]`/`[[` 跳转

#### 代码格式化 (conform.nvim)

- **按需格式化**：`<Leader>f` 格式化当前缓冲区（或可视选区），支持 LSP fallback
- **不自动保存**：默认关闭 `format_on_save`，保存不会意外改动代码

### 3. 代码检查 (nvim-lint)

- 异步执行，不阻塞编辑
- 在 `BufEnter` / `BufWritePost` / `InsertLeave` 时自动触发
- 仅当对应 linter 可执行文件存在时才启用（缺失则静默跳过）
- 检查结果通过统一的诊断 UI 展示（默认静音行内标记，见下文「诊断与 LSP」）

### 4. 搜索和导航

#### 模糊查找 (Telescope)

- 文件查找（`ff`）、全文搜索（`<C-p>`/`fg`）
- 快捷键、命令、man page、自动命令、帮助标签查找

#### 代码导航

- **跳转定义 / 引用 / 实现**：`gd` / `gr` / `gi`
- **符号大纲**：aerial，`<Leader>a` 切换
- **诊断列表**：trouble，`<Leader>xx` 等

### 5. Git 集成

- **Git 责任**：git-blame 显示每行的提交信息（`:GitBlameToggle`）
- **分支与差异**：状态栏显示当前分支与 diff 统计
- **文件状态**：文件树显示每个文件的 Git 状态

### 6. 调试功能 (nvim-dap + dap-ui)

- **断点管理**：`<Leader>b` 切换断点，`<Leader>B` 条件断点
- **单步调试**：`<F5>` 继续，`<F1>`/`<F2>`/`<F3>` 步入/步过/步出
- **调试界面**：`<Leader>du` 打开/关闭，含变量、调用栈、断点、监视、REPL

## 快捷键映射

> 注意：默认 Leader 键是 `\`。标注 *(面板)* 的键只在对应插件窗口内生效。

### 窗口与 tmux

| 快捷键  | 功能                       |
| ------- | -------------------------- |
| `<Tab>` | 切换窗口                   |
| `<C-h>` | 聚焦左侧窗口 / tmux 面板   |
| `<C-j>` | 聚焦下方窗口 / tmux 面板   |
| `<C-k>` | 聚焦上方窗口 / tmux 面板   |
| `<C-l>` | 聚焦右侧窗口 / tmux 面板   |

### 缓冲区管理

| 快捷键                    | 功能               |
| ------------------------- | ------------------ |
| `<Leader>0`–`<Leader>9`   | 切换到指定缓冲区   |
| `<Leader>ml`              | 向右移动当前缓冲区 |
| `<Leader>mh`              | 向左移动当前缓冲区 |
| `<Leader>dp`              | 选择并删除缓冲区   |
| `<Leader>dh`              | 删除左侧缓冲区     |
| `<Leader>dl`              | 删除右侧缓冲区     |

### 文件浏览器

| 快捷键       | 功能                        |
| ------------ | --------------------------- |
| `<C-n>`      | 切换文件树显示              |
| `<C-r>`      | 刷新文件树                  |
| `<Enter>`/`l`/`o` | 打开文件 / 展开目录 *(面板)* |
| `a` / `N`    | 新建文件/目录 *(面板)*      |
| `d` / `D`    | 删除 / 删除到回收站 *(面板)* |
| `r`          | 重命名 *(面板)*             |
| `c` / `x` / `p` | 复制 / 剪切 / 粘贴 *(面板)* |
| `y` / `Y` / `gy` | 复制文件名 / 相对路径 / 绝对路径 *(面板)* |
| `h`          | 关闭目录 *(面板)*           |
| `-`          | 返回上级目录 *(面板)*       |
| `S`          | 搜索节点 *(面板)*           |
| `f` / `F`    | 开始 / 清除实时过滤 *(面板)* |
| `H` / `I`    | 切换隐藏文件 / .gitignore 过滤 *(面板)* |
| `q` / `g?`   | 关闭 / 帮助 *(面板)*        |

### 搜索和查找

| 快捷键         | 功能         |
| -------------- | ------------ |
| `ff`           | 查找文件     |
| `<C-p>` / `fg` | 全文搜索     |
| `fk`           | 查找快捷键   |
| `fc`           | 查找命令     |
| `fa`           | 查找自动命令 |
| `fm`           | 查找手册页   |
| `fh`           | 查找帮助文档 |

### 代码编辑

| 快捷键       | 功能                                |
| ------------ | ----------------------------------- |
| `<C-Space>`  | 触发补全                            |
| `<Tab>`/`<S-Tab>` | 选择下一个 / 上一个补全项      |
| `<Enter>`    | 确认补全                            |
| `gD`         | 跳转到声明                          |
| `gd`         | 跳转到定义                          |
| `gi`         | 跳转到实现                          |
| `gr`         | 查找引用                            |
| `K`          | 悬停文档                            |
| `<C-k>`      | 函数签名帮助                        |
| `<Space>rn`  | 重命名符号                          |
| `<Space>ca`  | 代码操作（Code Action）             |
| `<Leader>f`  | 格式化代码                          |
| `gcc`/`gbc`  | 注释/取消注释行 / 块                |
| `gc` / `gb`  | 注释操作符（可视/操作符模式）       |

### 诊断与 LSP

| 快捷键           | 功能                   |
| ---------------- | ---------------------- |
| `[d` / `]d`      | 上一个 / 下一个诊断    |
| `<Space>e`       | 浮动窗显示诊断详情     |
| `<Space>q`       | 诊断发送到 location 列表 |
| `<Space>D`       | 跳转到类型定义         |
| `<Space>wa`/`wr`/`wl` | 工作区目录 添加/移除/列出 |

> 说明：诊断的行内标记（虚拟文本 / 符号 / 下划线）默认关闭，以减少「满屏红色标记」的视觉干扰；
> 诊断本身仍然可用——`<Space>e` 浮动窗查看**光标所在行**的详情、`[d`/`]d` 跳转、
> `<Leader>xx`（Trouble）查看工作区列表。若当前行没有诊断，`<Space>e` 不会弹出窗口。

### 编辑与移动

| 快捷键                       | 功能                                |
| ---------------------------- | ----------------------------------- |
| `n`/`N`/`*`/`#`/`g*`/`g#`    | 搜索并高亮计数所有匹配              |
| `<Leader>l`                  | 清除搜索高亮                        |
| `s` / `S` / `gs`             | Leap 向前 / 向后 / 跨窗口跳转       |
| `]]` / `[[`                  | 下一个 / 上一个同名符号引用         |
| `<C-h>`/`<C-j>`/`<C-k>`/`<C-l>` | 移动代码块（可视模式）           |

### 会话管理

| 快捷键       | 功能       |
| ------------ | ---------- |
| `<Leader>qs` | 保存会话   |
| `<Leader>ql` | 加载会话   |
| `<Leader>qd` | 停止会话   |

### 符号大纲与快速修复

| 快捷键       | 功能                          |
| ------------ | ----------------------------- |
| `<Leader>a`  | 切换符号大纲 (aerial)         |
| `<Leader>xx` / `<Leader>xw` | 切换工作区诊断列表 (Trouble) |
| `<Leader>xd` | 切换当前缓冲区诊断列表 (Trouble) |
| `<Leader>xl` | 切换 location 列表 (Trouble) |
| `<Leader>xq` | 切换 quickfix 列表 (Trouble) |
| `gR`         | 切换 LSP 引用列表 (Trouble) |

### 调试

| 快捷键       | 功能                 |
| ------------ | -------------------- |
| `<F5>`       | 启动 / 继续          |
| `<F1>`/`<F2>`/`<F3>` | 步入 / 步过 / 步出 |
| `<Leader>b`  | 切换断点             |
| `<Leader>B`  | 设置条件断点         |
| `<Leader>du` | 开关调试界面         |

### 翻译

| 快捷键      | 功能                     |
| ----------- | ------------------------ |
| `<Leader>t` | 在命令行翻译选中词       |
| `<Leader>w` | 在分割窗口中翻译选中词   |

### 终端

| 快捷键 | 功能                     |
| ------ | ------------------------ |
| `<Esc>` | 退出终端模式（回到普通模式） |

## 支持的编程语言

语言支持分三层：**tree-sitter 高亮** + **LSP 智能** + **格式化/lint**。

| 语言                | LSP server                | 格式化                     | Lint                    |
| ------------------- | ------------------------- | -------------------------- | ----------------------- |
| Lua                 | `lua_ls`                  | `lua-format`               | `luacheck`              |
| Python              | `pyright`                 | `black`, `isort`           | `flake8`, `mypy`        |
| C / C++             | `clangd`                  | `clang-format`             | `cpplint`               |
| Go                  | `gopls`                   | `goimports`                | `golangci-lint`         |
| Rust                | `rust_analyzer`           | `rustfmt`                  | —                       |
| JavaScript/TypeScript | `ts_ls`                 | `prettier`                 | `eslint_d`              |
| JSON / HTML / CSS   | `jsonls` / `html` / `cssls` | `prettier`               | `stylelint`(css/scss)   |
| YAML                | `yamlls`                  | `prettier`                 | `yamllint`              |
| Docker              | `dockerls`                | —                          | `hadolint`              |
| Markdown            | `marksman`                | `prettier`                 | `markdownlint`          |
| LaTeX               | `texlab`                  | —                          | —                       |
| Java                | `jdtls`                   | `clang-format`             | —                       |
| Shell               | —                         | —                          | `shellcheck`            |

### 添加新语言支持

1. 用 Mason 安装 LSP 服务器：`:Mason`（搜索并安装），或在
   [lua/ide/autocomplete.lua](../lua/ide/autocomplete.lua) 的 `ensure_installed` 中添加。
2. 安装 tree-sitter 解析器：`:TSInstall <lang>`，或加入
   [lua/ui/theme.lua](../lua/ui/theme.lua) 的 `selected` 列表。
3. （可选）在 [lua/ide/format.lua](../lua/ide/format.lua) 与
   [lua/ide/lint.lua](../lua/ide/lint.lua) 中补充格式化器/linter。

> 对于某些语言（如 C/C++），需要在项目根目录添加 `compile_commands.json` 或
> `compile_flags.txt`，LSP 才能正确解析 include。

## 主题配置

### 可用主题

- **onedark**（默认）
- **tokyonight**（tokyonight-night, tokyonight-storm, tokyonight-day, tokyonight-moon）
- **catppuccin**（catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha）
- **kanagawa**（kanagawa-wave, kanagawa-dragon, kanagawa-lotus）
- **gruvbox**

### 切换主题

```vim
:colorscheme tokyonight
:colorscheme catppuccin-mocha
:colorscheme kanagawa
:colorscheme gruvbox
```

## 自定义配置

### LSP 服务器配置

通过全局变量 `vim.g.lsp_server_configs` 覆盖某个 server 的配置（在 LSP 配置读取前设置）：

```lua
-- 在 init.lua 中添加
vim.g.lsp_server_configs = {
    clangd = {
        cmd = {"clangd", "--background-index", "--clang-tidy"},
    },
    gopls = {
        settings = {
            gopls = {
                analyses = {unusedparams = true},
                staticcheck = true,
            },
        },
    },
}
```

### 自定义快捷键

```lua
-- 在 init.lua 中添加
vim.keymap.set('n', '<Leader>custom', ':echo "Custom command"<CR>', {silent = true})
```

## 常见问题

### Q: 插件安装失败

**A**: 检查网络连接或使用代理。可删除 `~/.local/share/nvim` 后重启重新安装；也可用
`make deps` 手动同步。

### Q: LSP 不工作

**A**:

1. 检查语言服务器是否已安装：`:Mason`
2. 查看 LSP 状态与日志：`:checkhealth` 或 `:LspInfo`
3. 确保项目有正确的配置文件（如 C++ 的 `compile_commands.json`）
4. 重启 LSP 服务器：`:LspRestart`

### Q: 代码检查 / 格式化不生效

**A**: 对应工具未安装。执行 `:MasonToolsInstall` 安装配置声明的 linter / formatter，
或用 `:Mason` 单独安装。

### Q: tree-sitter 报错或高亮异常

**A**:

1. 确认已安装 `tree-sitter` CLI（≥ 0.26.1）和 C 编译器
2. `:checkhealth` 查看 treesitter 状态
3. 重新安装解析器：`:TSInstall <lang>` 或 `:TSUpdate`

### Q: 字体图标显示异常

**A**: 安装支持图标的字体，如 [Nerd Fonts](https://www.nerdfonts.com/)。

### Q: 性能问题

**A**:

1. 检查是否打开了大文件导致的性能问题
2. 用 `:Lazy` 查看插件加载情况
3. 调整 Tree-sitter 的解析器与延迟加载设置

### Q: 翻译功能不工作

**A**: 需要安装 `translate-shell`（命令 `trans`），且能访问在线翻译服务。见
[DEPENDENCIES.md](DEPENDENCIES.md)。

## 高级功能

### 会话管理

- 退出时自动保存，启动时按需恢复
- 快捷键：`<Leader>qs`（保存）、`<Leader>ql`（加载）、`<Leader>qd`（停止）

### 代码片段

- 由 LuaSnip 提供，支持自定义片段
- `<Tab>` 在补全项之间选择，或在片段占位符之间跳转

### 调试集成

- 基于 nvim-dap + nvim-dap-ui，支持多种语言的调试适配器
- 断点、变量、调用栈、REPL、监视都在一个可视化界面中

## 更新和维护

### 更新配置

```bash
cd ~/source/nvim-config.lua   # 或你实际克隆的位置
git pull --recurse-submodules
```

### 更新插件

```vim
:Lazy update
```

或在 shell 中：

```bash
make deps
```

### 清理缓存

```bash
rm -rf ~/.local/share/nvim
rm -rf ~/.cache/nvim
```

## 获取帮助

- **内置帮助**：`:help` 或 `<F1>`
- **插件文档**：`:help <plugin-name>`
- **键位映射**：`:map` 查看所有映射
- **健康检查**：`:checkhealth` 检查配置状态

## 贡献和反馈

如果您发现问题或有改进建议，欢迎提交 Issue、Pull Request 或参与讨论。

---

_享受高效的 Neovim 编程体验！_
