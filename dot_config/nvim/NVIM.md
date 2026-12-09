# Neovim cheat sheet

Leader is **Space**: `<leader>gd` means Space, then `g`, then `d`.
Config source: `~/.local/share/chezmoi/dot_config/nvim/` (edit with `chezmoi edit`, then `chezmoi apply`).

To search every mapping, including built-in ones: `:Telescope keymaps`.

## Files and navigation

| Keys | Action |
|---|---|
| `Ctrl-p` | Find files (Telescope) |
| `<leader>fg` | Live grep across the project |
| `<leader><leader>` | Recent files |
| `Ctrl-n` | Reveal file in Neo-tree (left) |

## Code (LSP)

| Keys | Action |
|---|---|
| `K` | Hover docs |
| `<leader>gd` | Go to definition |
| `<leader>gr` | References |
| `<leader>ca` | Code actions |
| `<leader>gf` | Format file (none-ls: stylua, prettier, black, isort) |

## Completion (insert mode)

| Keys | Action |
|---|---|
| `Ctrl-Space` | Open completions |
| `Enter` | Accept selected item |
| `Ctrl-e` | Close menu |
| `Ctrl-b` / `Ctrl-f` | Scroll docs popup |

## Git

| Keys | Action |
|---|---|
| `<leader>gp` | Preview hunk (gitsigns) |
| `<leader>gt` | Toggle current-line blame (gitsigns) |
| `:Git …` | Fugitive, e.g. `:Git`, `:Git blame`, `:Git diff` |

## Debugging (nvim-dap)

| Keys | Action |
|---|---|
| `<leader>dt` | Toggle breakpoint |
| `<leader>dc` | Start / continue (DAP UI opens automatically) |

## AI (CodeCompanion, local Ollama)

| Keys | Action |
|---|---|
| `<leader>ai` | Inline assistant (normal/visual) |
| `<leader>ac` | Toggle chat |
| `<leader>aa` | Actions menu |

Uses `$OLLAMA_HOST` or `http://127.0.0.1:11434`, model `gemma-inline:latest`.

## Management commands

| Command | Purpose |
|---|---|
| `:Lazy` | Plugin manager (update, sync, status) |
| `:Mason` | Install language servers, formatters, linters |
| `:checkhealth` | Diagnose problems |
| `:TSUpdate` | Update Treesitter parsers |
| `:LspInfo` | Language servers attached to this buffer |
