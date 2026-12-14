# Neovim config

lazy.nvim, native LSP (Mason), Telescope, oil, blink.cmp, conform, catppuccin.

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
| `]h` `[h` `<leader>hs` `hr` `hp` `hb` | Git hunks |
| `<leader>gd` `gh` `gH` `gc` | Diffview / file history / branch history / conflicts |
| `<leader>aa` `an` `ac` | CodeCompanion chat / new / actions |
| `<S-h>` `<S-l>` | Prev / next buffer |
| `<leader>w` `q` `x` `bd` `Q` | Save / close / save+close / delete buffer / quit |
| `<C-h/j/k/l>` | Move between splits and tmux panes |

## Commands

`:Lazy`, `:Mason`, `:checkhealth vim.lsp`, `:ConformInfo`
