# Neovim cheat sheet

Leader is **Space**: `<leader>gd` means Space, then `g`, then `d`.

**Forgot a key?** Press Space and wait: which-key shows what comes next.
`<leader>fk` searches every mapping; `<leader>?` lists keys for the current buffer.

Config source: `~/.local/share/chezmoi/dot_config/nvim/` (`chezmoi edit`, then `chezmoi apply`).
`<leader>fn` finds files in the live config.

## Everyday

| Keys | Action |
|---|---|
| `Ctrl-s` | Save (normal, insert, visual) |
| `Esc` | Clear search highlight |
| `Ctrl-\` | Toggle terminal (`<leader>tf` floating); `Esc Esc` leaves terminal mode |
| `gcc` / `gc` (visual) | Comment line / selection (built in) |
| `J` / `K` (visual) | Move selected lines down / up |
| `<` / `>` (visual) | Indent, keeping the selection |
| `u` / `Ctrl-r` | Undo / redo (undo history survives restarts) |

## Files, buffers and windows

| Keys | Action |
|---|---|
| `Ctrl-p` / `<leader>ff` | Find files |
| `<leader><leader>` / `<leader>fr` | Recent files |
| `<leader>fb` | Open buffers |
| `Shift-h` / `Shift-l` | Previous / next buffer |
| `<leader>bd` | Close buffer |
| `Ctrl-n` / `<leader>e` | Toggle file tree (follows the current file) |
| `Ctrl-h/j/k/l` | Move between windows |
| `<leader>wv` / `<leader>ws` / `<leader>wq` | Split vertical / horizontal, close window |

## Search

| Keys | Action |
|---|---|
| `<leader>fg` | Grep the project |
| `<leader>fw` | Grep word under cursor |
| `<leader>/` | Fuzzy search in this file |
| `<leader>fs` / `<leader>fS` | Symbols in file / project |
| `<leader>fd` | Diagnostics list |
| `<leader>fh` / `<leader>fc` | Help / commands |
| `<leader>f.` | Reopen last search |

In Telescope: `Ctrl-j/k` or arrows to move, `Enter` open, `Ctrl-v` / `Ctrl-x` open in a split, `Esc` close.

## Code (when a language server is attached)

| Keys | Action |
|---|---|
| `K` | Hover docs |
| `gd` / `<leader>gd` / `F12` | Go to definition |
| `gD` | Go to declaration |
| `<leader>gr` / `grr` / `<leader>cR` | References |
| `<leader>ci` / `gri` | Implementations |
| `F2` / `<leader>cr` / `grn` | Rename symbol |
| `<leader>ca` / `gra` | Code action |
| `<leader>gf` / `<leader>cf` | Format (also runs on save) |
| `<leader>cd` | Show diagnostic for this line |
| `]d` / `[d` | Next / previous diagnostic |
| `Ctrl-o` / `Ctrl-i` | Jump back / forward |

Formatters: stylua (Lua), ruff (Python, also sorts imports), prettier (JS/TS/CSS/HTML/JSON/YAML/Markdown), terraform fmt, shfmt. They use the project's own config.

## Completion (insert mode)

| Keys | Action |
|---|---|
| `Tab` / `Shift-Tab` | Next / previous item, or jump between snippet fields |
| `Enter` | Accept |
| `Ctrl-Space` | Open completions |
| `Ctrl-e` | Close menu |
| `Ctrl-b` / `Ctrl-f` | Scroll docs popup |

## Git

| Keys | Action |
|---|---|
| `<leader>gg` | Git status (fugitive: `s` stage, `u` unstage, `cc` commit, `=` diff) |
| `]h` / `[h` | Next / previous changed hunk |
| `<leader>gp` | Preview hunk |
| `<leader>gs` / `<leader>gS` | Stage hunk / whole file |
| `<leader>gR` | Reset hunk |
| `<leader>gb` | Blame this line |
| `<leader>gt` | Toggle inline blame |
| `<leader>gD` | Diff this file |

## Debugging

Reads `.vscode/launch.json` if the project has one; Python works without it.

| Keys | Action |
|---|---|
| `F5` / `<leader>dc` | Start / continue |
| `F9` / `<leader>dt` | Toggle breakpoint |
| `<leader>dB` | Conditional breakpoint |
| `F10` / `<leader>do` | Step over |
| `F11` / `<leader>di` | Step into |
| `<leader>dO` | Step out |
| `<leader>de` | Evaluate expression (or selection) |
| `<leader>du` | Toggle debug UI |
| `<leader>dl` / `<leader>dq` | Run last / stop |

## AI (CodeCompanion, local Ollama)

| Keys | Action |
|---|---|
| `<leader>ai` | Inline assistant (normal/visual) |
| `<leader>ac` | Toggle chat |
| `<leader>aa` | Actions menu |

Uses `$OLLAMA_HOST` or `http://127.0.0.1:11434`, model `gemma-inline:latest`.

## Toggles

| Keys | Action |
|---|---|
| `<leader>uf` | Format on save on/off |
| `<leader>uh` | Inlay hints |
| `<leader>uw` | Line wrap |
| `<leader>un` | Relative line numbers |

## Management commands

| Command | Purpose |
|---|---|
| `:Lazy` | Plugin manager (`S` sync, `U` update) |
| `:Mason` | Language servers, formatters, debuggers |
| `:ConformInfo` | Which formatter runs for this file |
| `:checkhealth` | Diagnose problems |
| `:TSUpdate` | Update Treesitter parsers |
| `:LspInfo` | Language servers attached to this buffer |
