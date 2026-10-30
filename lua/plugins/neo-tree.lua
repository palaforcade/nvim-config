return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  cmd = "Neotree",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  keys = {
    { "<leader>e", "<cmd>Neotree toggle left<cr>", desc = "Toggle file tree" },
    { "<leader>E", "<cmd>Neotree reveal left<cr>", desc = "Reveal current file in tree" },
  },
  init = function()
    local function open_sidebar_for_dir_arg()
      local arg = vim.fn.argv(0)
      if arg == "" or vim.fn.isdirectory(arg) ~= 1 then
        return
      end
      local dirbuf = vim.fn.bufnr(arg)
      vim.cmd("enew")
      if dirbuf ~= -1 then
        vim.cmd("bwipeout! " .. dirbuf)
      end
      vim.cmd("Neotree show left dir=" .. vim.fn.fnameescape(arg))
    end

    if vim.v.vim_did_enter == 1 then
      vim.schedule(open_sidebar_for_dir_arg)
    else
      vim.api.nvim_create_autocmd("VimEnter", {
        group = vim.api.nvim_create_augroup("neotree_dir_arg", { clear = true }),
        nested = true,
        callback = open_sidebar_for_dir_arg,
      })
    end
  end,
  opts = {
    close_if_last_window = true,
    popup_border_style = "rounded",
    window = {
      position = "left",
      width = 32,
      mappings = {
        ["<space>"] = "none",
        ["l"] = "open",
        ["h"] = "close_node",
        ["q"] = "close_window",
      },
    },
    filesystem = {
      hijack_netrw_behavior = "disabled",
      bind_to_cwd = true,
      cwd_target = { sidebar = "global", current = "global" },
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
        hide_gitignored = true,
      },
    },
    default_component_configs = {
      indent = { with_expanders = true },
    },
  },
}
