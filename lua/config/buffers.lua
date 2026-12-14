local M = {}

local function other_buffers(buf)
  return vim.tbl_filter(function(b)
    return b ~= buf and vim.fn.buflisted(b) == 1 and vim.bo[b].filetype ~= "oil"
  end, vim.api.nvim_list_bufs())
end

-- Closes the current buffer. The last one is replaced by oil, and closing oil
-- with nothing else open quits Neovim.
function M.close()
  local buf = vim.api.nvim_get_current_buf()
  local others = other_buffers(buf)

  if vim.bo[buf].filetype == "oil" then
    if #others == 0 then
      vim.cmd("qa")
    else
      require("oil").close()
    end
    return
  end

  if #others == 0 then
    require("oil").open()
  else
    vim.cmd(vim.tbl_contains(others, vim.fn.bufnr("#")) and "buffer #" or "bnext")
  end
  vim.cmd("bdelete " .. buf)
end

function M.close_all()
  local bufs = other_buffers(-1)
  require("oil").open(vim.fn.getcwd())
  for _, b in ipairs(bufs) do
    pcall(vim.cmd, "bdelete " .. b)
  end
end

return M
