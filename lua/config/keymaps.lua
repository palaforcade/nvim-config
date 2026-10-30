local keymap = vim.keymap.set

-- Window navigation handled by vim-tmux-navigator (Ctrl+h/j/k/l)

-- Deleting the last listed buffer with a plain `:bdelete` closes the window
-- instead of leaving it with an empty buffer, if another window (e.g. the
-- neo-tree sidebar) is open. With neo-tree's close_if_last_window, that
-- window close cascades into quitting Neovim entirely. Switching away from
-- the buffer before deleting it avoids ever leaving the window without one.
local function close_buffer()
  local buf = vim.api.nvim_get_current_buf()
  local alt = vim.fn.bufnr("#")
  if alt ~= -1 and alt ~= buf and vim.fn.buflisted(alt) == 1 then
    vim.cmd("buffer #")
  else
    vim.cmd("enew")
  end
  vim.cmd("bdelete " .. buf)
end

-- Buffer management
keymap("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
keymap("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
keymap("n", "<leader>bd", close_buffer, { desc = "Delete buffer" })

-- Quick save/quit
keymap("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
keymap("n", "<leader>q", close_buffer, { desc = "Close buffer" })
keymap("n", "<leader>qa", function()
  local bufs = vim.tbl_filter(function(b)
    return vim.fn.buflisted(b) == 1
  end, vim.api.nvim_list_bufs())
  vim.cmd("enew")
  for _, b in ipairs(bufs) do
    pcall(vim.cmd, "bdelete " .. b)
  end
end, { desc = "Close all buffers" })
keymap("n", "<leader>Q", "<cmd>qa<cr>", { desc = "Quit Neovim" })
keymap("n", "<leader>x", function()
  vim.cmd("w")
  close_buffer()
end, { desc = "Save and close buffer" })

-- Clear search highlight
keymap("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Better indenting
keymap("v", "<", "<gv", { desc = "Indent left" })
keymap("v", ">", ">gv", { desc = "Indent right" })

-- Move lines
keymap("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move line down" })
keymap("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move line up" })

-- Better paste
keymap("v", "p", '"_dP', { desc = "Paste without yanking" })

-- Keep cursor centered
keymap("n", "<C-d>", "<C-d>zz", { desc = "Scroll down" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "Scroll up" })
keymap("n", "n", "nzzzv", { desc = "Next search result" })
keymap("n", "N", "Nzzzv", { desc = "Previous search result" })
