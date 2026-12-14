# Neovim config

lazy.nvim, native LSP (Mason), fzf-lua, oil, blink.cmp, conform, gitsigns, codediff, catppuccin.

Leader: `Space`. Press it and wait for which-key.

## Layout

- `lua/config/`: options, keymaps, autocmds, lazy bootstrap
- `lua/plugins/`: one file per concern

## Python (uv)

- `pyright` for types, `ruff` for lint and format (conform runs `ruff_organize_imports` + `ruff_format` on save).
- Pyright's root is the nearest `uv.lock` or `.venv`, so uv workspace members use the workspace `.venv`.
- Pyright uses `<root>/.venv/bin/python`. Run `uv sync` if imports are unresolved.

## Keys

| Key | Action |
|-----|--------|
| `<leader>e` | Toggle Oil at the last browsed directory |
| `<leader>o` / `-` | Oil at workspace root / parent directory |
| `<leader>ff` `fG` `fr` | Files / git files / recent |
| `<leader>fg` `fc` `f/` | Grep / word under cursor / in buffer |
| `<leader>fb` `fs` `fS` `fd` `fh` | Buffers / symbols / workspace symbols / diagnostics / help |
| `gd` `gr` `gI` `gD` | Definition / references / implementation / declaration |
| `K` | Hover |
| `<leader>ca` `rn` `D` | Code action / rename / type definition |
| `[d` `]d` `<leader>d` | Prev / next / show diagnostic |
| `<leader>cf` | Format |
| `<leader>cm` | Mason |
| `<leader>th` | Toggle inlay hints |
| `<leader>gd` | Diff view of working tree changes (`q` closes, `g?` for help) |
| `<leader>gb` / `gB` | Blame line (popup) / toggle inline blame |
| `<S-h>` `<S-l>` | Prev / next buffer |
| `<leader>w` `q` `x` `bd` `bD` `Q` | Save / close / save+close / delete buffer / delete all buffers / quit |
| `saiw"` `sd"` `sr"'` | Surround word with quotes / delete quotes / change `"` to `'` |
| `<C-h/j/k/l>` | Move between splits and tmux panes |

## Commands

`:Lazy`, `:Mason`, `:checkhealth vim.lsp`, `:ConformInfo`
