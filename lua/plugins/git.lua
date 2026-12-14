return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    keys = {
      {
        "<leader>gb",
        function()
          require("gitsigns").blame_line({ full = true })
        end,
        desc = "Blame line",
      },
      {
        "<leader>gB",
        function()
          require("gitsigns").toggle_current_line_blame()
        end,
        desc = "Toggle inline blame",
      },
    },
    opts = {},
  },

  {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = { { "<leader>gd", "<cmd>CodeDiff<cr>", desc = "Git diff view" } },
  },
}
