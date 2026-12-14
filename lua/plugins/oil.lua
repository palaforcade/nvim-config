local last_dir

local function toggle()
  if vim.bo.filetype == "oil" then
    require("oil").close()
  else
    require("oil").open(last_dir)
  end
end

return {
  "stevearc/oil.nvim",
  lazy = false,
  dependencies = { "echasnovski/mini.icons" },
  keys = {
    { "<leader>e", toggle, desc = "Toggle file explorer (last dir)" },
    { "<leader>o", function() require("oil").open(vim.fn.getcwd()) end, desc = "File explorer at root" },
    { "-", "<cmd>Oil<cr>", desc = "Parent directory" },
  },
  opts = {
    default_file_explorer = true,
    skip_confirm_for_simple_edits = true,
    view_options = { show_hidden = true },
    keymaps = {
      ["<C-h>"] = false,
      ["<C-l>"] = false,
      ["<C-x>"] = { "actions.select", opts = { horizontal = true } },
      ["q"] = { desc = "Close (quit if last)", callback = require("config.buffers").close },
    },
  },
  config = function(_, opts)
    require("oil").setup(opts)
    vim.api.nvim_create_autocmd("User", {
      group = vim.api.nvim_create_augroup("oil_last_dir", { clear = true }),
      pattern = "OilEnter",
      callback = function(event)
        last_dir = require("oil").get_current_dir(event.data.buf) or last_dir
      end,
    })
  end,
}
