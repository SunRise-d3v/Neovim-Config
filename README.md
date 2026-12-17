# Neovim-Config

My Neovim text editor configuration, which includes an installed theme, autocompletion, keybindings, as well as configured plugins and LSP servers.

## Features

- Theme: [catppuccin](https://github.com/catppuccin/nvim) (macchiato)
- Plugin management with the built-in `vim.pack`
- Statusline: lualine
- Autocompletion: mini.completion
- Syntax highlighting: tree-sitter
- LSP servers installed via Mason: `clangd` (C), `asm-lsp` (assembly), `lua-language-server` (Lua)
- Custom keybindings and sensible editor defaults

## Structure

```
.
├── init.lua
├── lsp/
│   ├── asm_lsp.lua
│   ├── clangd.lua
│   └── lua_ls.lua
└── lua/
    ├── config.lua      -- editor options
    ├── keymapping.lua  -- keybindings
    ├── plugins.lua     -- plugins and their setup
    └── lsp.lua         -- enabled LSP servers and diagnostics
```

## Requirements

- Neovim 0.12+ (uses `vim.pack` and `:restart`)
- `git`
- `gcc` and the `tree-sitter` CLI (only for tree-sitter parsers)
- `cargo` (only if installing `asm-lsp` through Mason)

## Installation

```bash
git clone https://github.com/<your-username>/Neovim-Config ~/.config/nvim
nvim
```

On the first launch, confirm the plugin installation, then install the language servers:

```
:MasonInstall clangd asm-lsp lua-language-server
```

Check that servers are attached with `:checkhealth vim.lsp`.

## Keybindings

Leader key: `Space`

| Key | Mode | Action |
|---|---|---|
| `<leader>e` | n | Open file explorer |
| `<leader><Tab>` | n | Next tab |
| `<leader>s` | n | Save file |
| `<leader>r` | n | Restart Neovim |
| `<leader>R` | n | Replace word under cursor in file |
| `<C-Up>` / `<C-Down>` | n, i, v | Move line or selection up/down |
| `<C-d>` / `<C-u>` | n | Half-page scroll, cursor centered |
| `gd` / `gD` | n | Go to definition / declaration (with LSP) |
