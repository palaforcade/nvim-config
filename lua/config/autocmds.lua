local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight on yank
autocmd("TextYankPost", {
  group = augroup("highlight_yank", { clear = true }),
  callback = function()
    vim.highlight.on_yank({ timeout = 200 })
  end,
})

-- Remove trailing whitespace on save
autocmd("BufWritePre", {
  group = augroup("trim_whitespace", { clear = true }),
  pattern = "*",
  callback = function()
    local save_cursor = vim.fn.getpos(".")
    vim.cmd([[%s/\s\+$//e]])
    vim.fn.setpos(".", save_cursor)
  end,
})

-- Return to last edit position
autocmd("BufReadPost", {
  group = augroup("last_position", { clear = true }),
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Close certain filetypes with q
autocmd("FileType", {
  group = augroup("close_with_q", { clear = true }),
  pattern = { "help", "man", "qf", "lspinfo", "checkhealth" },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- Auto-cd to the git repo root (tab-local) so tools that rely on cwd
-- (git-conflict.nvim, telescope, etc.) work regardless of which file/subdir
-- a buffer was opened from
autocmd("BufEnter", {
  group = augroup("auto_root", { clear = true }),
  callback = function(event)
    if vim.bo[event.buf].buftype ~= "" then
      return
    end
    local root = vim.fs.root(event.buf, ".git")
    if root and root ~= vim.fn.getcwd() then
      vim.cmd.tcd(root)
    end
  end,
})

-- Dim the background when the tmux pane loses focus, matching tmux's
-- window-style dimming (tmux only paints areas nvim doesn't draw over)
local saved_normal_hl, saved_normal_nc_hl

autocmd("FocusLost", {
  group = augroup("dim_on_focus_lost", { clear = true }),
  callback = function()
    saved_normal_hl = saved_normal_hl or vim.api.nvim_get_hl(0, { name = "Normal" })
    saved_normal_nc_hl = saved_normal_nc_hl or vim.api.nvim_get_hl(0, { name = "NormalNC" })
    vim.api.nvim_set_hl(0, "Normal", { bg = "#11111b" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "#11111b" })
  end,
})

autocmd("FocusGained", {
  group = augroup("undim_on_focus_gained", { clear = true }),
  callback = function()
    if saved_normal_hl then
      vim.api.nvim_set_hl(0, "Normal", saved_normal_hl)
    end
    if saved_normal_nc_hl then
      vim.api.nvim_set_hl(0, "NormalNC", saved_normal_nc_hl)
    end
  end,
})

-- Auto-create directories on save
autocmd("BufWritePre", {
  group = augroup("auto_create_dir", { clear = true }),
  callback = function(event)
    if event.match:match("^%w%w+://") then
      return
    end
    local file = vim.loop.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})
