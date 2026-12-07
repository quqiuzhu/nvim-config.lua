# nvim-config.lua

A modular, IDE-grade Neovim configuration written in Lua, built on [lazy.nvim][lazy].

Before this project, I was using [SpaceVim][spacevim], So I inherit habits and borrow ideas from it.

- [Try](#try)
- [Install](#install)
- [What is an IDE, and where Neovim fits](#what-is-an-ide-and-where-neovim-fits)
- [Design](#design)
- [IDE Features](#ide-features)
- [Mapping](#mapping)
- [Command & AutoCommand](#command--autocommand)
- [Language](#language)
- [Formatter](#formatter)
- [Linter](#linter)
- [Reference](#reference)

## Try

The project is working in progress, you can try it by the docker image

```
> git clone --recurse-submodules https://github.com/quqiuzhu/nvim-config.lua /your/path
> cd /your/path
> make dev dir=/your/code/explore/dir
```

Then you'll in a docker instance, run `nvim` to install packages, when install is done, quit nvim by
type `:q` and run `nvim` again to experience.

## Install

Requires neovim 0.11+ (tested on 0.12.x).

First, clone this project and submodules to you computer, and link to your nvim config path(~/.config/nvim)

```
> git clone --recurse-submodules https://github.com/quqiuzhu/nvim-config.lua /your/path
> ln -s /your/path ~/.config/nvim
```

Then install packages by type `nvim` command, when install is done, restart nvim to use.

For the complete dependency list — what mason installs automatically, which external tools you
must install yourself, and per-platform (macOS / Linux) install commands — see
[docs/DEPENDENCIES.md](docs/DEPENDENCIES.md).

## What is an IDE, and where Neovim fits

### What is an IDE

An **IDE (Integrated Development Environment)** is a single application that folds the whole
software-development loop into one surface, so you never have to leave it to get work done. The
capabilities that turn a plain text editor into an IDE are:

| Capability            | What it gives you                                                        |
| --------------------- | ------------------------------------------------------------------------ |
| Editing               | Modal/multi-cursor editing, macros, registers, text objects               |
| Navigation            | Go to definition/reference/implementation, symbol outline, fuzzy finding  |
| Completion            | Language-aware suggestions, snippets, signature help                      |
| Diagnostics           | Errors/warnings/lints shown inline as you type                            |
| Formatting            | Deterministic code style, on demand or on save                            |
| Refactoring           | Rename symbol, code actions, quick fixes                                  |
| Debugging             | Breakpoints, stepping, variables, call stack, watch/repl                  |
| Version control       | Blame, branch/diff status, hunks navigation                               |
| Build / run / terminal| Embedded terminal, task runners, test runners                             |
| Multi-language        | The above working across many languages, not just one                     |

This project assembles **all** of those capabilities on top of Neovim — see
[IDE Features](#ide-features) for which plugin provides which capability.

### Neovim's advantage

Neovim is a refactor of Vim that keeps the editor *modal and composable* while adding a
first-class Lua API, an async job system, and a built-in LSP client. For an IDE, that means:

- **Keystroke economy.** Modal editing (`d`, `ciw`, `.`, macros, counts) expresses a lot of edits
  with very few keys, and the same motions compose everywhere.
- **Built-in, not bolted-on.** LSP, Treesitter parsing, diagnostics and the terminal are part of
  Neovim core; plugins only *configure* them instead of re-implementing them.
- **Configured with a real language.** Lua (0.11+ also supports `vim.lsp.config`) makes the config
  testable and refactorable, unlike long `vimscript` files.
- **Runs anywhere.** It lives in the terminal, so the same setup works locally, over SSH, on a
  server, or next to `tmux` panes.
- **Startup you control.** Lazy-loading and disabling built-in plugins keep startup fast without
  giving up features.
- **An editor that grows with you.** Over 100k plugins; you can always script the missing piece.

> *"Use a single editor well. The editor should be an extension of your hand."* — The Pragmatic Programmer

## Design

### Goals

1. **Editor-first, IDE-grade.** Keep Vim's editing model intact, then layer IDE capabilities on top.
2. **Inherit habits, not config.** Borrow SpaceVim's muscle memory (see [Keymap philosophy](#keymap-philosophy)) so migrating is cheap.
3. **One responsibility per module.** Each feature is an isolated file with a uniform interface.
4. **Fast by default.** Lazy-load plugins, disable unused built-ins, avoid work at startup.
5. **Declarative and reversible.** Plugin specs live in one place; toggling a feature is deleting a module from one list.

### Architecture

```
nvim-config.lua/
├── init.lua                    # entrypoint: require('main')
├── lua/
│   ├── main.lua                # declares the enabled module list
│   ├── common/                 # framework: not features
│   │   ├── manager.lua         # bootstrap lazy.nvim, collect & load plugins
│   │   ├── config.lua          # cross-platform info (os, paths, data_dir)
│   │   ├── option.lua          # global vim options, leader, disabled builtins
│   │   ├── mapping.lua         # chained keymap DSL (item/set_keymaps)
│   │   └── event.lua           # (reserved)
│   ├── ide/                    # language intelligence
│   │   ├── autocomplete.lua    # LSP + completion + diagnostics
│   │   ├── format.lua          # conform.nvim
│   │   ├── lint.lua            # nvim-lint + mason-tool-installer
│   │   ├── debug.lua           # nvim-dap + dap-ui
│   │   ├── comment.lua         # Comment.nvim
│   │   └── git.lua             # git-blame + gitsigns
│   ├── editor/                 # editing ergonomics
│   │   ├── enhance.lua         # which-key, hlslens, leap, neoscroll, autopairs, move, persistence
│   │   ├── tmux.lua            # Navigator (nvim <-> tmux panes)
│   │   └── translate.lua       # translate.nvim
│   └── ui/                     # visual surface
│       ├── theme.lua           # colorschemes, treesitter, colorizer, illuminate
│       ├── explorer.lua        # nvim-tree
│       ├── finder.lua          # telescope
│       ├── statusbar.lua       # lualine
│       ├── tab.lua             # bufferline
│       ├── outline.lua         # aerial
│       ├── quickfix.lua        # trouble
│       ├── dashboard.lua       # alpha-nvim
│       └── terminal.lua        # terminal-mode keymap
├── tests/                      # plenary busted specs + smoke test
├── docs/                       # user/dev documentation
└── Makefile                    # fmt / deps / lint / test / smoke / build / dev
```

`lua/main.lua` is the single source of truth for what is enabled:

```lua
local module_names = {
    'ide.autocomplete', 'ide.format', 'ide.lint', 'ide.comment', 'ide.git', 'ide.debug',
    'ui.terminal', 'ui.explorer', 'ui.finder', 'ui.statusbar', 'ui.tab',
    'ui.theme', 'ui.outline', 'ui.quickfix', 'ui.dashboard',
    'editor.enhance', 'editor.tmux', 'editor.translate',
}
```

### Module interface

Every feature module implements the same four methods, so `manager` can treat them uniformly:

```lua
local module = {}
module.__index = module

function module:new()            -- constructor (metatable-based prototype)
function module:plugins()        -- return lazy.nvim plugin specs (array)
function module:config()         -- module-level configuration (rarely used)
function module:mapping()        -- keymaps registered outside plugin specs (rarely used)
return module
```

Most configuration lives inside each plugin's `config`/`keys`/`event` fields in `plugins()`;
`config()`/`mapping()` exist for code that does not belong to any single plugin.

### Plugin management

`common/manager.lua` boots [lazy.nvim][lazy] (cloning `--filter=blob:none --branch=stable` into
`stdpath('data')/lazy` on first run), then:

1. loads every module listed in `module_names`,
2. flattens all `plugins()` results into one spec,
3. calls `require('lazy').setup({ spec = ..., ... })`.

Lazy is configured with a shallow git log (`log = {'-8'}`), a 120s timeout, and
`rocks = { enabled = false }` (we don't use LuaRocks-provided plugins, which avoids build
failures). The clone URL is overridable via `NVIM_GIT_URL_FORMAT` for mirrors/proxies.

### Keymap philosophy

- **Short and memorable.** `ff` = *find files*, `fg` = *find grep*, `fk` = *find keymaps*…
- **Grouped.** Buffer ops under `<Leader>m*`/`<Leader>d*`, diagnostics under `<Leader>x*`, LSP
  under `<Space>*`, sessions under `<Leader>q*`, debug under `<F1>`–`<F5>` + `<Leader>b`.
- **Discoverable.** [which-key.nvim][which-key] pops up the grouped keybindings after pressing
  `<Leader>` or `<Space>`, so you don't have to memorize everything up front.
- **Ctrl for high-frequency, single-hand actions.** `<C-n>` toggle tree, `<C-p>` live grep,
  `<C-hjkl>` window/tmux navigation.
- **Leader is `\`** (SpaceVim heritage), not `<Space>`.
- **Core keymaps are shared across editors**, so muscle memory transfers.

### Startup & performance

- Disabled built-in plugins we don't use (`matchparen`, `netrw` + `netrwPlugin`, `gzip`,
  `tarPlugin`, `zipPlugin`, etc.) in `common/option.lua`.
- Plugins are lazy-loaded by `event`/`cmd`/`keys`/`ft` (e.g. telescope on keys, conform on
  `BufWritePre`, lint on `BufReadPre`, aerial on `VeryLazy`).
- `nvim-treesitter` runs at `priority = 900` with `lazy = false` because highlighting must be
  ready early; the active colorscheme runs at `priority = 1000`, while the others load on demand.
- `updatetime = 300`, `timeoutlen = 800` balance responsiveness against accidental triggers.
- External tool installation (mason) is **not** run at startup (`run_on_start = false` in
  [lint.lua](lua/ide/lint.lua)) to keep the first paint clean.

## IDE Features

### Code editing

Plain Vim editing is kept intact, then enhanced by [editor/enhance.lua](lua/editor/enhance.lua):

| Plugin | Role |
| --- | --- |
| [which-key.nvim][which-key] | Popup of available keybindings after pressing `<Leader>` or `<Space>`; groups are labeled (format, translate, trouble, dap, session, LSP…) |
| [nvim-autopairs][autopairs] | Insert matching brackets/quotes automatically |
| [move.nvim][move] | Move the current line/selection with `<C-j>`/`<C-k>`/`<C-h>`/`<C-l>` (visual) |
| [leap.nvim][leap] | Jump to any location with `s`/`S`/`gs` using labeled targets |
| [neoscroll.nvim][neoscroll] | Smooth animated scrolling for `<C-u>`/`<C-d>`/`<C-b>`/`<C-f>`/`zt`/`zz`/`zb` |
| [nvim-hlslens][hlslens] | Highlight and count all matches after `n`/`N`/`*`/`#`, `<Leader>l` clears |
| [Comment.nvim][comment] | `gcc`/`gbc` toggle line/block comments, `gc`/`gb` operators |
| [persistence.nvim][persistence] | Save/load/stop sessions with `<Leader>qs`/`<Leader>ql`/`<Leader>qd` |
| [vim-illuminate][illuminate] | Highlight other occurrences of the word under the cursor; `]]`/`[[` jump |

### Completion & code intelligence (LSP)

[ide/autocomplete.lua](lua/ide/autocomplete.lua) wires a full LSP stack:

- **[mason.nvim][mason]** + **[mason-lspconfig][mason-lspconfig]** install and register language
  servers listed in [Language](#language). Servers are enabled through Neovim's own
  `vim.lsp.config()` / `vim.lsp.enable()` API, with per-server overrides readable from the
  `vim.g.lsp_server_configs` table.
- **[nvim-cmp][cmp]** is the completion engine, sourcing from LSP, snippets
  ([LuaSnip][luasnip]), filesystem paths and the current buffer (in that priority order).
- **[lsp_signature.nvim][lsp-signature]** renders the signature of the function being typed.
- Diagnostics are surfaced via `vim.diagnostic`, and both the statusline ([lualine][lualine]) and
  the [trouble][trouble] panel can render them. **Inline markers are muted by default** —
  `virtual_text`, `signs` and `underline` are disabled in
  [autocomplete.lua](lua/ide/autocomplete.lua) to keep the screen calm. Diagnostics are still fully
  usable: `<Space>e` opens a float for the current line, `[d`/`]d` navigate, and the
  [trouble][trouble] panel lists them. The float is empty when the cursor line has no diagnostic.

Key highlights: `<C-Space>` complete, `<Tab>`/`<S-Tab>` select, `<CR>` confirm, `gd` definition,
`gr` references, `<Space>rn` rename, `<Space>ca` code action, `K` hover. Full list in
[Mapping](#mapping).

### Formatting

[ide/format.lua](lua/ide/format.lua) uses [conform.nvim][conform]. Formatting is **manual**:
press `<Leader>f` (LSP fallback enabled). `format_on_save` is intentionally disabled so save
never surprises you. See the [Formatter](#formatter) table for the per-filetype mapping.

### Linting

[ide/lint.lua](lua/ide/lint.lua) uses async [nvim-lint][nvim-lint]. Linters are declared per
filetype, then **filtered by executable availability at runtime** (`vim.fn.executable`), so a
missing linter silently degrades instead of erroring. Linting re-runs on `BufEnter`,
`BufWritePost` and `InsertLeave`. Verified tooling is installed by
[mason-tool-installer][tool-installer] (linters *and* formatters) on demand via
`:MasonToolsInstall`. Lint results are reported through the same (muted-by-default) diagnostic UI as
LSP diagnostics — see above. See the [Linter](#linter) table.

### Debugging

[ide/debug.lua](lua/ide/debug.lua) provides a DAP client through [nvim-dap][dap], a UI through
[nvim-dap-ui][dap-ui], adapter auto-install through [mason-nvim-dap][mason-dap], and a
Lua-in-Neovim adapter through [one-small-step-for-vimkind][osv].

Adapters auto-installed: `python` (debugpy), `delve` (Go), `js` (Node), `codelldb`
(C/C++/Rust), `javadbg`, `cppdbg`, `kotlin`, `php`; Lua via `nlua`.

The UI opens with a left column (scopes/breakpoints/stacks/watches) and a bottom panel
(repl/console). Keys: `<F5>` continue, `<F1>`/`<F2>`/`<F3>` step into/over/out, `<Leader>b`
toggle breakpoint, `<Leader>B` conditional breakpoint, `<Leader>du` toggle the UI.

### Multi-language support

Language support is **three-layered** and largely automatic:

1. **Syntax highlighting** — [nvim-treesitter][treesitter] (`main` branch) parses source into a
   syntax tree; Neovim's built-in highlighter consumes it. Parsers are installed on startup for
   the languages in [Language](#language).
2. **Intelligence** — an LSP server per language, installed by mason-lspconfig.
3. **Quality** — a formatter (conform) and linter (nvim-lint) per filetype.

Adding a language = add its parser to `selected` in [theme.lua](lua/ui/theme.lua), its server to
`ensure_installed` in [autocomplete.lua](lua/ide/autocomplete.lua), and its formatter/linter to
the tables in [format.lua](lua/ide/format.lua) / [lint.lua](lua/ide/lint.lua).

### Version control

- [git.lua](lua/ide/git.lua) keeps Git integration intentionally small:

| Plugin | Role |
| --- | --- |
| [git-blame.nvim][gitblame] | Show per-line blame and open the commit in a browser |
| [gitsigns.nvim][gitsigns] | Show added/changed/deleted line markers in the sign column |

- [git-blame.nvim][gitblame] shows per-line blame (disabled in tree/outline buffers). Use
  `:GitBlameToggle`, `:GitBlameOpenCommitURL` etc.
- [gitsigns.nvim][gitsigns] adds lightweight signcolumn markers for added/changed/deleted lines.
- [lualine][lualine] shows the current branch and diff stats; [nvim-tree][nvim-tree] shows
  per-file git status glyphs.

### Search & navigation

- **[telescope.nvim][telescope]** (backed by `rg`) powers fuzzy find over files, live grep,
  keymaps, commands, man pages, autocommands and help tags.
- **[aerial.nvim][aerial]** gives a symbol outline (Treesitter + LSP), toggled with `<Leader>a`.
- **[trouble.nvim][trouble]** aggregates diagnostics/references/quickfix in one list.
- **[vim-illuminate][illuminate]** highlights same-symbol occurrences.

### UI

- Five colorschemes are available in [theme.lua](lua/ui/theme.lua): **onedark** loads at startup,
  while tokyonight, catppuccin, kanagawa, and gruvbox load on demand via `:colorscheme <name>`.
- [lualine][lualine] statusline: mode, file, location, diagnostics, LSP client, encoding,
  fileformat, git branch/diff.
- [bufferline][bufferline] renders buffers (not tabs) in the tabline, with diagnostics off.
- [alpha-nvim][alpha] dashboard with a random ASCII "cowsay" header, MRU files, `e` new file and
  `q` quit buttons.
- [nvim-tree][nvim-tree] explorer auto-opens on `VimEnter` and quits Neovim when it is the last
  remaining window.
- [nvim-colorizer.lua][colorizer] renders color values inline.

## Mapping

Keymaps should be short, and you don't need too many of them, the core keymaps may be shared across editors.

Default leader is `\`. Entries marked *(panel)* only apply inside that plugin's window.

| Module | Mode | Key Bindings | Descriptions |
| --- | --- | --- | --- |
| Window | Normal | `<Tab>` | Switch window |
| Window | Normal | `<C-h>` | Focus left window / tmux pane |
| Window | Normal | `<C-j>` | Focus down window / tmux pane |
| Window | Normal | `<C-k>` | Focus up window / tmux pane |
| Window | Normal | `<C-l>` | Focus right window / tmux pane |
| Buffer | Normal | `<Leader>0`–`<Leader>9` | Switch to buffer by ordinal |
| Buffer | Normal | `<Leader>ml` | Move current buffer right |
| Buffer | Normal | `<Leader>mh` | Move current buffer left |
| Buffer | Normal | `<Leader>dp` | Pick and delete a buffer |
| Buffer | Normal | `<Leader>dh` | Delete buffers to the left |
| Buffer | Normal | `<Leader>dl` | Delete buffers to the right |
| Explorer | Normal | `<C-n>` | Toggle file tree |
| Explorer | Normal | `<C-r>` | Refresh file tree |
| Explorer | Normal | `<CR>` / `l` / `o` | Open file / toggle directory *(panel)* |
| Explorer | Normal | `a` / `N` | Create file or directory *(panel)* |
| Explorer | Normal | `d` | Delete *(panel)* |
| Explorer | Normal | `D` | Trash (recycle bin) *(panel)* |
| Explorer | Normal | `r` | Rename *(panel)* |
| Explorer | Normal | `c` / `x` / `p` | Copy / cut / paste *(panel)* |
| Explorer | Normal | `y` / `Y` / `gy` | Copy name / relative path / absolute path *(panel)* |
| Explorer | Normal | `h` | Collapse directory *(panel)* |
| Explorer | Normal | `-` | Change dir to parent *(panel)* |
| Explorer | Normal | `S` | Search node *(panel)* |
| Explorer | Normal | `f` / `F` | Start / clear live filter *(panel)* |
| Explorer | Normal | `H` / `I` | Toggle dotfile / gitignore filter *(panel)* |
| Explorer | Normal | `q` / `g?` | Close / help *(panel)* |
| Search | Normal | `ff` | Find files |
| Search | Normal | `<C-p>` / `fg` | Live grep (by content) |
| Search | Normal | `fk` | Find keymaps |
| Search | Normal | `fc` | Find commands |
| Search | Normal | `fm` | Find man pages |
| Search | Normal | `fa` | Find autocommands |
| Search | Normal | `fh` | Find help tags |
| Search | Normal | `<C-n>` / `<C-p>` | Next / previous item *(panel)* |
| Search | Normal | `<CR>` | Confirm selection *(panel)* |
| Search | Normal | `<C-x>` / `<C-v>` / `<C-t>` | Open in split / vsplit / tab *(panel)* |
| Search | Normal | `<C-u>` / `<C-d>` | Scroll preview up / down *(panel)* |
| Search | Normal | `<Esc>` | Close *(panel)* |
| Outline | Normal | `<Leader>a` | Toggle symbol outline (aerial) |
| Outline | Normal | `<CR>` / `<C-v>` / `<C-s>` | Jump / vsplit / split *(panel)* |
| Outline | Normal | `o` / `l` / `h` | Toggle / open / close node *(panel)* |
| Outline | Normal | `{` / `}` / `[[` / `]]` | Previous / next symbol *(panel)* |
| Outline | Normal | `q` / `g?` | Close / help *(panel)* |
| Quickfix | Normal | `<Leader>xx` / `<Leader>xw` | Toggle workspace diagnostics (Trouble) |
| Quickfix | Normal | `<Leader>xd` | Toggle current-buffer diagnostics (Trouble) |
| Quickfix | Normal | `<Leader>xl` | Toggle location list (Trouble) |
| Quickfix | Normal | `<Leader>xq` | Toggle quickfix list (Trouble) |
| Quickfix | Normal | `gR` | Toggle LSP references (Trouble) |
| Quickfix | Normal | `<CR>` / `o` | Jump / jump and close *(panel)* |
| Quickfix | Normal | `<C-x>` / `<C-v>` / `<C-t>` | Open in split / vsplit / tab *(panel)* |
| Quickfix | Normal | `r` / `m` / `K` | Refresh / toggle mode / hover *(panel)* |
| Quickfix | Normal | `q` / `<Esc>` | Close / cancel preview *(panel)* |
| Complete | Insert | `<C-Space>` | Trigger completion |
| Complete | Insert | `<Tab>` / `<S-Tab>` | Select next / previous item (or jump snippet) |
| Complete | Insert | `<CR>` | Confirm completion |
| Complete | Insert | `<C-d>` / `<C-f>` | Scroll completion docs up / down |
| Diagnostic | Normal | `<Space>e` | Show diagnostic in float |
| Diagnostic | Normal | `[d` / `]d` | Previous / next diagnostic |
| Diagnostic | Normal | `<Space>q` | Send diagnostics to location list |
| LSP | Normal | `gD` | Go to declaration |
| LSP | Normal | `gd` | Go to definition |
| LSP | Normal | `gi` | Go to implementation |
| LSP | Normal | `gr` | List references |
| LSP | Normal | `K` | Hover documentation |
| LSP | Normal | `<C-k>` | Signature help |
| LSP | Normal | `<Space>D` | Go to type definition |
| LSP | Normal | `<Space>rn` | Rename symbol |
| LSP | Normal | `<Space>ca` | Code action |
| LSP | Normal | `<Space>wa` / `<Space>wr` / `<Space>wl` | Workspace folder add / remove / list |
| Format | Normal | `<Leader>f` | Format buffer (or selection in visual) |
| Comment | Normal | `gcc` / `gbc` | Toggle line / block comment |
| Comment | Normal+Visual | `gc` / `gb` | Line / block comment operator |
| Edit | Normal | `n` / `N` / `*` / `#` / `g*` / `g#` | Search with lens highlight |
| Edit | Normal | `<Leader>l` | Clear search highlight (`:noh`) |
| Edit | Normal | `s` / `S` / `gs` | Leap forward / backward / from window |
| Edit | Normal | `]]` / `[[` | Next / previous occurrence of word under cursor |
| Edit | Visual | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Move block left / down / up / right |
| Session | Normal | `<Leader>qs` / `<Leader>ql` / `<Leader>qd` | Save / load / stop session |
| Debug | Normal | `<F5>` | Start / continue |
| Debug | Normal | `<F1>` / `<F2>` / `<F3>` | Step into / over / out |
| Debug | Normal | `<Leader>b` | Toggle breakpoint |
| Debug | Normal | `<Leader>B` | Set conditional breakpoint |
| Debug | Normal | `<Leader>du` | Toggle DAP UI |
| Translate | Normal+Visual | `<Leader>t` | Translate selection to command line |
| Translate | Normal+Visual | `<Leader>w` | Translate selection in a split window |
| Terminal | Terminal | `<Esc>` | Exit terminal mode (`<C-\><C-n>`) |

> The tree and panel sections show the most-used keys; press `g?` (tree/aerial) or see
> `:help nvim-tree-mappings`, `:help trouble` for the full set.

## Command & AutoCommand

### Commands

Provided by plugins (all available after the owning plugin loads):

| Command | Plugin | Description |
| --- | --- | --- |
| `:Lazy` / `:Lazy sync` / `:Lazy update` | lazy.nvim | Plugin dashboard / sync / update |
| `:Mason` | mason.nvim | Manage LSP/DAP/linters/formatters |
| `:MasonToolsInstall` / `:MasonToolsUpdate` | mason-tool-installer | Install/update declared linters & formatters |
| `:MasonInstall <pkg>` | mason.nvim | Install one mason package |
| `:TSInstall <lang>` / `:TSUpdate` / `:TSUninstall <lang>` | nvim-treesitter | Manage tree-sitter parsers |
| `:ConformInfo` | conform.nvim | Show formatter availability for current buffer |
| `:Trouble diagnostics toggle` / `:Trouble lsp_references toggle` … | trouble.nvim v3 | Toggle a specific Trouble view |
| `:AerialToggle` | aerial.nvim | Toggle the symbol outline |
| `:NvimTreeToggle` / `:NvimTreeRefresh` | nvim-tree | Toggle / refresh the file tree |
| `:Translate <engine> <target>` | translate.nvim | Translate text/selection |
| `:GitBlameToggle` / `:GitBlameOpenCommitURL` | git-blame.nvim | Blame line / open commit in browser |
| `:DapContinue` / `:DapToggleBreakpoint` … | nvim-dap | Debugger commands |
| `:checkhealth` | Neovim | Health check (config, LSP, Treesitter) |

Makefile (shell) targets:

| Command | Description |
| --- | --- |
| `make fmt` | Format Lua sources with `lua-format` |
| `make deps` | Sync plugins (`nvim --headless "+Lazy! sync" +qa`) |
| `make lint` | Static check with `luacheck` |
| `make test` | Run plenary busted specs in `tests/` |
| `make smoke` | Headless start-up smoke test (`tests/smoke.sh`) |
| `make build` / `make dev dir=...` | Build / run the Docker dev image |

### AutoCommands

| Event | Pattern | Group | Action | Source |
| --- | --- | --- | --- | --- |
| `FileType` | all | — | `pcall(vim.treesitter.start)` (start highlighting for the buffer) | [theme.lua](lua/ui/theme.lua) |
| `VimEnter` | `*` | — | Open the file tree | [explorer.lua](lua/ui/explorer.lua) |
| `BufEnter` | `*` (nested) | — | Quit Neovim when nvim-tree is the last window | [explorer.lua](lua/ui/explorer.lua) |
| `BufEnter`,`BufWritePost`,`InsertLeave` | all | `lint` | Run `lint.try_lint()` for the filetype | [lint.lua](lua/ide/lint.lua) |
| `VimLeavePre` | — | `persistence` | Save the current session | [enhance.lua](lua/editor/enhance.lua) |
| `DirChanged` | `*` | `alpha_temp` | Redraw the alpha dashboard (refresh MRU) | [startify.lua](lua/ui/startify.lua) |

## Language

Language servers are installed by mason-lspconfig (in [autocomplete.lua](lua/ide/autocomplete.lua))
and enabled through Neovim's built-in LSP client:

| Language | Server |
| --- | --- |
| Lua | `lua_ls` |
| Python | `pyright` |
| C / C++ | `clangd` |
| Go | `gopls` |
| Rust | `rust_analyzer` |
| JavaScript / TypeScript | `ts_ls` |
| JSON / HTML / CSS | `jsonls` / `html` / `cssls` |
| YAML | `yamlls` |
| Docker | `dockerls` |
| Markdown | `marksman` |
| LaTeX | `texlab` |
| Java | `jdtls` |

Install more servers with `:Mason` (or add them to `ensure_installed`), then restart Neovim.

> A language server is not enough on its own. For C/C++ you still need a
> `compile_commands.json` or `compile_flags.txt` in the project root for
> [clangd][clangd] to resolve includes.

Tree-sitter parsers installed on startup (in [theme.lua](lua/ui/theme.lua)):

```
c  cpp  python  java  go  rust  ruby  javascript  typescript  tsx  lua
gitignore  make  scss  sql  solidity  svelte  yaml  toml  vim  vimdoc
query  json  cmake  scala  proto
```

> `markdown` and `json` highlighting ship with Neovim's runtime parsers and need no install.
> Add a parser with `:TSInstall <lang>` (or append it to `selected`); it requires the
> `tree-sitter` CLI (≥ 0.26.1) and a C compiler — see
> [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md).

## Formatter

Formatting is provided by [conform.nvim][conform] (see [format.lua](lua/ide/format.lua)), run with
`<Leader>f` (with LSP fallback). Formatters come from mason (installed via
`:MasonToolsInstall`).

| Filetype | Formatter(s) |
| --- | --- |
| `lua` | `lua-format` |
| `javascript` `typescript` `html` `css` `scss` `less` `json` `yaml` `markdown` `vue` | `prettier` |
| `c` `cpp` `objc` `proto` `glsl` `java` | `clang-format` |
| `rust` | `rustfmt` |
| `go` | `goimports` |
| `python` | `black`, `isort` |

Custom arguments are applied for `lua-format` (4-space indent) and `prettier`
(`--stdin-filepath $FILENAME --single-quote`).

## Linter

Linting is provided by [nvim-lint][nvim-lint] (see [lint.lua](lua/ide/lint.lua)), run
automatically on `BufEnter` / `BufWritePost` / `InsertLeave`. A linter is only used if its
executable is present, so nothing errors when a tool is missing.

| Filetype | Linter(s) |
| --- | --- |
| `lua` | `luacheck` |
| `python` | `flake8`, `mypy` |
| `javascript` `typescript` | `eslint_d` |
| `go` | `golangci-lint` |
| `sh` `bash` | `shellcheck` |
| `markdown` | `markdownlint` |
| `yaml` | `yamllint` |
| `dockerfile` | `hadolint` |
| `css` `scss` | `stylelint` |
| `c` `cpp` | `cpplint` |
| `html` | `tidy` (not installed by default) |

## Reference

- [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md) — dependency layers and per-platform install
- [docs/USER_GUIDE.md](docs/USER_GUIDE.md) — user guide (Chinese)
- [docs/PLUGINS.md](docs/PLUGINS.md) — plugin inventory and upgrade history
- [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) — architecture and development guide (Chinese)

[spacevim]: https://github.com/SpaceVim/SpaceVim
[lazy]: https://github.com/folke/lazy.nvim
[autopairs]: https://github.com/windwp/nvim-autopairs
[move]: https://github.com/fedepujol/move.nvim
[leap]: https://codeberg.org/andyg/leap.nvim
[neoscroll]: https://github.com/karb94/neoscroll.nvim
[hlslens]: https://github.com/kevinhwang91/nvim-hlslens
[comment]: https://github.com/numToStr/Comment.nvim
[persistence]: https://github.com/folke/persistence.nvim
[illuminate]: https://github.com/RRethy/vim-illuminate
[mason]: https://github.com/williamboman/mason.nvim
[mason-lspconfig]: https://github.com/williamboman/mason-lspconfig.nvim
[cmp]: https://github.com/hrsh7th/nvim-cmp
[luasnip]: https://github.com/L3MON4D3/LuaSnip
[lsp-signature]: https://github.com/ray-x/lsp_signature.nvim
[conform]: https://github.com/stevearc/conform.nvim
[nvim-lint]: https://github.com/mfussenegger/nvim-lint
[tool-installer]: https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim
[dap]: https://github.com/mfussenegger/nvim-dap
[dap-ui]: https://github.com/rcarriga/nvim-dap-ui
[mason-dap]: https://github.com/jay-babu/mason-nvim-dap.nvim
[osv]: https://github.com/jbyuki/one-small-step-for-vimkind
[treesitter]: https://github.com/nvim-treesitter/nvim-treesitter
[gitblame]: https://github.com/f-person/git-blame.nvim
[gitsigns]: https://github.com/lewis6991/gitsigns.nvim
[lualine]: https://github.com/nvim-lualine/lualine.nvim
[nvim-tree]: https://github.com/nvim-tree/nvim-tree.lua
[telescope]: https://github.com/nvim-telescope/telescope.nvim
[aerial]: https://github.com/stevearc/aerial.nvim
[trouble]: https://github.com/folke/trouble.nvim
[which-key]: https://github.com/folke/which-key.nvim
[bufferline]: https://github.com/akinsho/bufferline.nvim
[alpha]: https://github.com/goolord/alpha-nvim
[colorizer]: https://github.com/NvChad/nvim-colorizer.lua
[clangd]: https://clangd.llvm.org/installation.html
[prettier]: https://prettier.io
