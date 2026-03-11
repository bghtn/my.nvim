# my.nvim

Personal Neovim configuration built on [lazy.nvim](https://github.com/folke/lazy.nvim).

## Structure

```
~/.config/nvim/
├── init.lua
└── lua/lockie/
    ├── lazy.lua          # Plugin manager bootstrap
    ├── options.lua       # Vim options
    ├── keymaps.lua       # Global keymaps
    └── plugins/          # Plugin configs (one file per plugin/group)
```

## Plugins

### Editor

| Plugin | Purpose |
|--------|---------|
| `tpope/vim-sleuth` | Auto-detects indentation (`shiftwidth`, `tabstop`) from file content |
| `echasnovski/mini.ai` | Extended text objects (`a`, `i`) |
| `echasnovski/mini.surround` | Add/change/delete surrounding characters |
| `echasnovski/mini.pairs` | Auto-close brackets, quotes, etc. |
| `mbbill/undotree` | Visual undo history (`<leader>u`) |

### LSP & Completion

| Plugin | Purpose |
|--------|---------|
| `neovim/nvim-lspconfig` | LSP client configuration |
| `williamboman/mason.nvim` | LSP/tool installer |
| `williamboman/mason-lspconfig.nvim` | Bridges mason with lspconfig |
| `WhoIsSethDaniel/mason-tool-installer.nvim` | Auto-installs formatters/linters (`ruff`, `stylua`) |
| `saghen/blink.cmp` | Completion engine with LSP, path, snippet, buffer sources |
| `j-hui/fidget.nvim` | LSP progress spinner |
| `folke/lazydev.nvim` | Neovim Lua API completion (Lua files only) |

**LSP Servers:** `basedpyright` (Python), `lua_ls` (Lua), `gopls` (Go)

### Formatting

| Plugin | Purpose |
|--------|---------|
| `stevearc/conform.nvim` | Format on save — `ruff_format` (Python), `gofmt` (Go), `stylua` (Lua) |

### Navigation & Search

| Plugin | Purpose |
|--------|---------|
| `nvim-telescope/telescope.nvim` | Fuzzy finder for files, grep, buffers, git |
| `nvim-telescope/telescope-fzf-native.nvim` | Native fzf sorter for telescope |

### Git

| Plugin | Purpose |
|--------|---------|
| `lewis6991/gitsigns.nvim` | Git diff signs in the gutter |
| `kdheepak/lazygit.nvim` | LazyGit UI inside Neovim (`<leader>gg`) |

### Python

| Plugin | Purpose |
|--------|---------|
| `linux-cultist/venv-selector.nvim` | Select and activate Poetry/uv virtualenvs via Telescope |

### UI

| Plugin | Purpose |
|--------|---------|
| `olivercederborg/poimandres.nvim` | Colorscheme |
| `nvim-lualine/lualine.nvim` | Statusline — mode, branch, diagnostics, active venv (Python), clock |
| `lukas-reineke/indent-blankline.nvim` | Indent guides |
| `nvim-treesitter/nvim-treesitter` | Syntax highlighting and indentation |
| `nvim-treesitter/nvim-treesitter-context` | Pins current scope header while scrolling (disabled by default) |
| `folke/which-key.nvim` | Keybind popup with helix preset |
| `folke/todo-comments.nvim` | Highlights TODO/FIXME/NOTE comments |
| `folke/trouble.nvim` | Diagnostics panel |
| `supermaven-inc/supermaven-nvim` | AI code completion |

## Keymaps

### LSP (`<leader>l`)

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | References |
| `K` | Hover docs |
| `<C-k>` (insert) | Signature help |
| `<leader>lr` | Rename symbol |
| `<leader>la` | Code action |
| `<leader>lf` | Format file |
| `<leader>lt` | Type definition |
| `<leader>ld` | Diagnostic float |
| `<leader>lp` | Cycle basedpyright type checking mode (`off` → `basic` → `standard` → `strict` → `all`) |
| `[d` / `]d` | Prev / next diagnostic |

### Find (`<leader>f`)

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |
| `<leader>fh` | Help tags |
| `<leader>fp` | Project (git) files |
| `<leader>ft` | Todo comments |

### Git (`<leader>g`)

| Key | Action |
|-----|--------|
| `<leader>gg` | LazyGit |
| `<leader>gb` | Git branches |
| `<leader>gc` | Git commits |
| `<leader>gs` | Git status |

### Diagnostics (`<leader>x`)

| Key | Action |
|-----|--------|
| `<leader>xx` | Workspace diagnostics |
| `<leader>xb` | Buffer diagnostics |
| `<leader>xs` | Symbols |
| `<leader>xq` | Quickfix list |

### Venv (`<leader>v`)

| Key | Action |
|-----|--------|
| `<leader>vs` | Select Python virtualenv |

### Other

| Key | Action |
|-----|--------|
| `<leader>u` | Toggle undotree |

## Dependencies

- [`fd`](https://github.com/sharkdp/fd) — used by venv-selector and telescope
- [`ripgrep`](https://github.com/BurntSushi/ripgrep) — used by telescope live grep
- [`lazygit`](https://github.com/jesseduffield/lazygit) — used by lazygit.nvim
- A [Nerd Font](https://www.nerdfonts.com/) — for icons
