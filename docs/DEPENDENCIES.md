# 依赖管理与安装

本文说明本配置的依赖层级、哪些由工具自动管理、以及需要在 **macOS / Linux** 上手动安装的外部依赖。

## 1. 依赖分三层

| 层级 | 内容 | 谁来安装 |
| --- | --- | --- |
| ① Neovim 插件 | lazy.nvim 及全部 Lua 插件 | `make deps`（即 `nvim --headless "+Lazy! sync" +qa`），或首次启动 `nvim` 时自动安装 |
| ② Mason 工具 | LSP server、DAP adapter、linter、formatter | 在 nvim 内由 mason 自动/半自动安装，**无需手动** |
| ③ 系统外部依赖 | 命令行工具、C 编译器、语言工具链 | 需要自己用系统包管理器安装（本文重点） |

> 判断某个工具属哪一层：只要能在 `:Mason` 列表里找到（如 `lua_ls`、`clang-format`、`codelldb`），
> 它就在第 ② 层；否则就是第 ③ 层。

## 2. 硬性前置（不装则 nvim 无法正常使用）

| 依赖 | 用途 | 备注 |
| --- | --- | --- |
| Neovim ≥ 0.11 | 运行本配置 | 本项目实测 0.12.x |
| `git` | lazy.nvim 拉取/更新插件 | |
| `curl` + `tar` | nvim-treesitter 下载并解压解析器 | |
| C 编译器（`cc`/`clang`/`gcc`） | 编译 tree-sitter 解析器 | |
| `tree-sitter` CLI ≥ 0.26.1 | `nvim-treesitter`（`main` 分支）编译/安装解析器 | **必须用包管理器安装，不能用 npm 版本** |

## 3. Mason 自动管理的依赖（无需手动安装）

这些工具由配置声明，mason 会安装到 `~/.local/share/nvim/mason/`（其 `bin/` 仅在 nvim 内部注入 PATH）。

### LSP server —— [autocomplete.lua](../lua/ide/autocomplete.lua)（`mason-lspconfig`，启动时自动安装）

`lua_ls` `pyright` `clangd` `gopls` `rust_analyzer` `ts_ls` `jsonls` `html` `cssls` `yamlls` `dockerls` `marksman` `texlab` `jdtls`

### Linter / Formatter —— [lint.lua](../lua/ide/lint.lua)（`mason-tool-installer`）

`luacheck` `flake8` `mypy` `eslint_d` `golangci-lint` `shellcheck` `markdownlint` `yamllint` `hadolint` `stylelint` `cpplint` `luaformatter`（提供 `lua-format`）`prettier` `clang-format` `goimports` `black` `isort`

> 该模块设置了 `run_on_start = false`，**不会在启动时自动安装**。
> 首次使用请手动执行 `:MasonToolsInstall`。

### DAP adapter —— [debug.lua](../lua/ide/debug.lua)（`mason-nvim-dap`，`automatic_installation = true`）

`python`(debugpy) `delve` `js` `codelldb` `javadbg` `cppdbg` `kotlin` `php`

> `automatic_installation = true` 会在每次启动时检查并补装，因此 headless 启动时可能看到
> `[mason-nvim-dap] installing ...` 日志，属正常现象。

## 4. Mason 之外的外部依赖

以下工具**不在** mason 中，需要自行安装。除“必需”外均可选，缺失时对应功能会静默降级或不可用。

| 工具 | 作用 | 相关文件 | 必要性 |
| --- | --- | --- | --- |
| `tree-sitter` CLI | 安装 treesitter 解析器 | [theme.lua](../lua/ui/theme.lua) | **必需** |
| `rg`（ripgrep） | 全文本搜索（`<C-p>` / `<leader>fg`） | [finder.lua](../lua/ui/finder.lua) | 强烈建议 |
| `fd` | Telescope 按文件名查找（`ff`）加速 | [finder.lua](../lua/ui/finder.lua) | 可选 |
| `trash` | nvim-tree 删除到回收站（`D`） | [explorer.lua](../lua/ui/explorer.lua) | 可选 |
| `tmux` | 在 nvim 与 tmux 面板间跳转 | [tmux.lua](../lua/editor/tmux.lua) | 可选 |
| `translate-shell`（`trans`） | 翻译（`<leader>t` / `<leader>w`） | [translate.lua](../lua/editor/translate.lua) | 可选 |
| `luacheck` | `make lint` 静态检查 | [Makefile](../Makefile) | 开发用 |
| `lua-format` | `make fmt` 格式化 | [Makefile](../Makefile) | 开发用 |
| `make` | 运行 Makefile 目标 | [Makefile](../Makefile) | 开发用 |

### 语言工具链（按需）

只有开发对应语言时才需要。mason 提供的 LSP/格式化器是预编译二进制，但部分工具仍需语言自身的运行时：

| 语言 | 需要 | 用途 |
| --- | --- | --- |
| Rust | `rustup`（含 `rustfmt`） | `rustfmt` 格式化、`rust_analyzer` |
| Go | Go 工具链 | 编译/调试 Go 项目 |
| Java | JDK 21+ | `jdtls` 依赖 JDK |
| Node.js | `node`/`npm` | 部分前端工具链 |
| Python | `python3`/`pip` | 开发 Python 项目 |

## 5. 各平台安装命令

### macOS（Homebrew）

```bash
# 硬性前置
xcode-select --install            # 提供 clang（C 编译器），若未装过
brew install neovim git curl tree-sitter-cli

# 常用外部依赖
brew install ripgrep fd trash tmux translate-shell make

# 开发工具（可选）
brew install luacheck luaformatter

# 语言工具链（按需）
brew install go node python
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh   # Rust（含 rustfmt）
brew install --cask temurin       # JDK（配合 jdtls）
```

### Linux

> **重要**：发行版仓库里的 `neovim` 往往过旧（< 0.11），**不要**直接用 `apt install neovim`。
> 建议用官方预编译包或 snap/flatpak。示例（Linux x86_64）：

```bash
# Neovim（官方 AppImage，推荐）
curl -LO https://github.com/neovim/neovim/releases/download/v0.12.5/nvim-linux-x86_64.appimage
chmod +x nvim-linux-x86_64.appimage
sudo mv nvim-linux-x86_64.appimage /usr/local/bin/nvim
```

`tree-sitter` CLI：仓库有则直接用，没有则用 cargo 安装（需 Rust）：

```bash
# Arch
sudo pacman -S tree-sitter-cli
# Fedora（若仓库提供）
sudo dnf install tree-sitter-cli
# 通用兜底（需要 Rust 工具链）
cargo install tree-sitter-cli
```

其余外部依赖按发行版安装：

| 工具 | Debian/Ubuntu (apt) | Fedora (dnf) | Arch (pacman) |
| --- | --- | --- | --- |
| git | `git` | `git` | `git` |
| curl / tar | `curl tar` | `curl tar` | `curl tar` |
| C 编译器 | `build-essential` | `gcc make` | `base-devel` |
| ripgrep | `ripgrep` | `ripgrep` | `ripgrep` |
| fd | `fd-find` ⚠️ | `fd-find` | `fd` |
| tmux | `tmux` | `tmux` | `tmux` |
| recycle bin | `trash-cli` ⚠️ | `trash-cli` | `trash-cli` |
| translate-shell | `translate-shell` | `translate-shell` | `translate-shell` |
| luacheck | `luarocks install luacheck` | `luarocks install luacheck` | `lua-luacheck` |
| lua-format | `luarocks install luaformatter` | 同左 | `luarocks install luaformatter` |

⚠️ **两处命名差异需要处理**：

- **`fd`**：Debian/Ubuntu 安装后命令名是 `fdfind`，Telescope 找的是 `fd`。做一次软链即可：

  ```bash
  sudo ln -s "$(command -v fdfind)" /usr/local/bin/fd
  ```

- **`trash`**：`trash-cli` 提供的命令是 `trash-put`，而本配置在 [explorer.lua](../lua/ui/explorer.lua#L214)
  中写的是 `trash`。二选一：

  ```bash
  # 方案 A：建软链，保持配置不变
  sudo ln -s "$(command -v trash-put)" /usr/local/bin/trash
  # 方案 B：改配置为 trash-put
  ```

一键安装（Debian/Ubuntu 示例，Neovim 请单独按上面的 AppImage 方式装）：

```bash
sudo apt update
sudo apt install -y git curl tar build-essential ripgrep fd-find tmux \
    translate-shell trash-cli luarocks make
sudo ln -sf "$(command -v fdfind)" /usr/local/bin/fd
sudo ln -sf "$(command -v trash-put)" /usr/local/bin/trash
# 语言工具链（按需）
sudo apt install -y golang-go nodejs npm python3 python3-pip default-jdk
```

一键安装（Fedora 示例）：

```bash
sudo dnf install -y git curl tar gcc make ripgrep fd-find tmux translate-shell trash-cli
# 语言工具链（按需）
sudo dnf install -y golang nodejs python3 python3-pip java-21-openjdk
```

一键安装（Arch 示例）：

```bash
sudo pacman -S --needed git curl tar base-devel ripgrep fd tmux translate-shell trash-cli
sudo pacman -S --needed go nodejs python python-pip jdk-openjdk
```

## 6. 安装后自检

```bash
# 硬性前置
nvim --version        # ≥ 0.11
tree-sitter --version # ≥ 0.26.1
cc --version

# 外部依赖是否就位
for c in git curl tar rg tree-sitter tmux trans trash; do
  printf '%-14s %s\n' "$c" "$(command -v "$c" || echo MISSING)"
done
```

在 nvim 内：

- `:checkhealth` —— 检查整体环境（含 treesitter、lsp）。
- `:MasonToolsInstall` —— 安装/补齐第 ② 层的 linter + formatter。
- `:Mason` —— 打开 mason 面板查看安装状态。
- `:TSInstall <lang>` —— 手动安装某个 tree-sitter 解析器。

## 7. 插件同步与更新

```bash
make deps     # 同步 lazy.nvim 插件（含 treesitter 解析器的 :TSUpdate）
make lint     # luacheck 静态检查
make test     # plenary 单元测试
make smoke    # 真实配置 headless 启动冒烟测试
```
