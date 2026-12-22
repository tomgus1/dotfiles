# Neovim cheat sheet

Leader is **Space**: `<leader>gd` means Space, then `g`, then `d`.

**Forgot a key?** Press Space and wait: which-key shows what comes next.
`<leader>fk` searches every mapping; `<leader>?` lists keys for the current buffer.

Config source: `~/.local/share/chezmoi/dot_config/nvim/` (see [Updating this config](#updating-this-config)).
`<leader>fn` finds files in the live config.

## Everyday

| Keys | Action |
|---|---|
| `Ctrl-s` | Save (normal, insert, visual) |
| `<leader>qq` / `:qa` | Quit Neovim (`:q` only closes the current window) |
| `Esc` | Clear search highlight |
| `Ctrl-\` | Toggle the bottom terminal; also closes any open terminal from inside it |
| `<leader>T` | Toggle a separate floating terminal |
| `Esc Esc` | Leave terminal mode (to scroll or copy); `i` to type again |
| `gcc` / `gc` (visual) | Comment line / selection (built in) |
| `J` / `K` (visual) | Move selected lines down / up |
| `<` / `>` (visual) | Indent, keeping the selection |
| `u` / `Ctrl-r` | Undo / redo (undo history survives restarts) |

## Command line (`:`)

| Keys | Action |
|---|---|
| type after `:` | Suggestions pop up (fuzzy, recently used first) |
| `Tab` / `Shift-Tab` | Move through suggestions |
| `Up` / `Down` | History, filtered by what you've typed |
| `q:` | Whole command history as a buffer; `Enter` runs a line |

## Files, buffers and windows

| Keys | Action |
|---|---|
| `Ctrl-p` / `<leader>ff` | Find files |
| `<leader><leader>` / `<leader>fr` | Recent files |
| `<leader>fb` | Search open files |
| `Shift-h` / `Shift-l` | Previous / next tab |
| `Ctrl-^` | Back to the file you were just in |
| `<leader>bd` | Close tab (asks if unsaved) |
| `<leader>bb` | Pick a tab by letter |
| `<leader>bp` | Pin tab |
| `<leader>bo` / `<leader>bl` / `<leader>br` | Close other tabs / tabs to the left / right |
| `Alt-,` / `Alt-.` | Move tab left / right |
| `Enter` / `s` / `S` (in the tree) | Open file / in a side-by-side split / in a split below |
| `Ctrl-n` / `<leader>e` | Toggle file tree (follows the current file); opens by itself, with your last session, for `nvim` / `nvim <dir>` |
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
| `<leader>fh` / `<leader>fc` | Help / all commands |
| `<leader>f:` | Command history (search and rerun) |
| `<leader>f.` | Reopen last search |

In Telescope: `Ctrl-n` / `Ctrl-p` or arrows to move, `Enter` open, `Ctrl-v` / `Ctrl-x` open in a vertical / horizontal split, `Esc` close.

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

Language servers: pyright + ruff (Python), tsc + eslint (TypeScript/JavaScript; TypeScript 7's own server, the project's `tsc` when it has one), lua_ls, terraformls, yamlls, jsonls, html, cssls, dockerls, bashls, rust_analyzer.

Formatters: stylua (Lua), ruff (Python, also sorts imports), prettier (JS/TS/CSS/HTML/JSON/YAML/Markdown), terraform fmt, shfmt. They use the project's own config.

## Completion (insert mode)

| Keys | Action |
|---|---|
| `Tab` / `Shift-Tab` | Next / previous item; with the menu closed, `Tab` accepts the AI suggestion, else jumps snippet fields |
| `Enter` | Accept |
| `Ctrl-Space` | Open completions |
| `Ctrl-e` | Close menu |
| `Ctrl-b` / `Ctrl-f` | Scroll docs popup |

## AI suggestions (minuet, local Ollama `qwen-inline`)

Grey text appears after a short pause while typing. Runs locally; no network.

| Keys | Action |
|---|---|
| `Tab` / `Alt-A` | Accept the whole suggestion |
| `Alt-a` / `Alt-w` | Accept one line / one word |
| `Alt-]` / `Alt-[` | Next / previous suggestion (or ask for one) |
| `Alt-e` | Dismiss |
| `<leader>ua` | Turn automatic suggestions on/off |

## Sessions

Starting `nvim` (or `nvim .`) in a folder reopens the files and splits you had
there last time. The session saves itself when you quit. Opening a single file
(`nvim file`) never restores one. The file tree and terminals aren't saved.

| Keys | Action |
|---|---|
| `<leader>sr` | Restore this folder's session |
| `<leader>sl` | Pick a session from any folder |
| `<leader>sd` | Don't save the session when quitting this time |

## Problems

| Keys | Action |
|---|---|
| `<leader>xx` | All errors and warnings (open files) |
| `<leader>xb` | This file only |
| `<leader>xs` | Symbols outline |
| `<leader>xr` | References and definitions of the symbol under the cursor |
| `<leader>xq` | Quickfix list |

In the list: `Enter` jumps, `q` closes.

## Tests (pytest, vitest)

| Keys | Action |
|---|---|
| `<leader>tt` | Run the test under the cursor |
| `<leader>tf` / `<leader>ta` | Run the file / all tests |
| `<leader>tl` | Rerun the last run |
| `<leader>td` | Debug the test under the cursor (breakpoints work) |
| `<leader>tx` | Stop |
| `<leader>ts` | Summary tree (`r` runs the test under the cursor there) |
| `<leader>to` / `<leader>tO` | Output of this test / output panel |
| `]t` / `[t` | Next / previous failed test |

Python tests use the nearest `.venv` or `venv`, searching upwards.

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

## Claude Code (claudecode.nvim)

Claude runs in a split on the right and sees your current file and selection.
Proposed edits open in their own tab as a side-by-side diff (original left, proposal
right) with Claude at 25%; the tab closes and you're back where you were once you
accept or reject. You can edit the proposal before accepting: `:w` accepts your version.
Long lines: `zl` / `zh` scroll sideways (both panes move together), `zL` / `zH` by half
a screen, or `<leader>uw` to wrap.
In the proposal: `:w` accepts, `:q` rejects (same as `<leader>aa` / `<leader>ad`).

| Keys | Action |
|---|---|
| `<leader>ac` | Toggle the Claude split; first open continues this folder's last chat |
| `<leader>an` | First open starts a fresh chat instead (`/clear` inside Claude does the same later) |
| `<leader>af` | Focus Claude |
| `<leader>ar` / `<leader>aC` | Pick a past session / continue the last one |
| `<leader>am` | Select model |
| `<leader>ab` | Add current file to the conversation |
| `<leader>as` (visual) | Send selection |
| `<leader>as` (in Neo-tree) | Add file under the cursor |
| `<leader>aa` / `<leader>ad` | Accept / reject the proposed diff |
| `Ctrl-\ Ctrl-n` | Leave the Claude terminal (`Esc` goes to Claude), then `Ctrl-h` back to code |

**One chat per package:** Claude stores conversations per folder, so start Neovim in
the package (`cd package && nvim`), one Neovim per package like VSCode windows.
Each keeps its own Claude and its own history.

A `claude` started in another terminal connects with `/ide`.
Problems: `:checkhealth claudecode`, `:ClaudeCodeStatus`.

## Toggles

| Keys | Action |
|---|---|
| `<leader>uf` | Format on save on/off |
| `<leader>ua` | AI suggestions on/off |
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
| `:Trouble` / `:Neotest` | Problems panel / test runner commands |

## Updating this config

1. `chezmoi edit ~/.config/nvim/<file>` (or edit in `~/.local/share/chezmoi/dot_config/nvim/`)
2. `chezmoi apply ~/.config/nvim`, then restart Neovim
3. `:Lazy sync` if plugins changed
4. `chezmoi re-add ~/.config/nvim/lazy-lock.json` to keep plugin versions in chezmoi
5. Deleted a plugin file? Delete it from `~/.config/nvim/lua/plugins/` too; chezmoi won't
