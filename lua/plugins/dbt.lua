return {
  "PedramNavid/dbtpal",
  dependencies = { "nvim-lua/plenary.nvim" },
  ft = { "sql", "yaml" },
  keys = {
    { "<leader>drf", "<cmd>DbtRun<cr>", desc = "dbt: Run model" },
    { "<leader>drp", "<cmd>DbtRunAll<cr>", desc = "dbt: Run all models" },
    { "<leader>dtf", "<cmd>DbtTest<cr>", desc = "dbt: Test model" },
    { "<leader>dc", "<cmd>DbtCompile<cr>", desc = "dbt: Compile model" },
  },
  config = function()
    require("dbtpal").setup({})
  end,
}
