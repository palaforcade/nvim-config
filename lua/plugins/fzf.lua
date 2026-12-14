local function pick(name, opts)
  return function()
    require("fzf-lua")[name](opts)
  end
end

-- Stay scoped to the launch dir instead of the repo root (see options.lua)
local scoped = function()
  return { cwd = vim.g.launch_cwd }
end

return {
  "ibhagwan/fzf-lua",
  dependencies = { "echasnovski/mini.icons" },
  cmd = "FzfLua",
  keys = {
    { "<leader>ff", function() require("fzf-lua").files(scoped()) end, desc = "Find files" },
    { "<leader>fG", function() require("fzf-lua").git_files(scoped()) end, desc = "Git files" },
    { "<leader>fr", pick("oldfiles"), desc = "Recent files" },
    { "<leader>fg", function() require("fzf-lua").live_grep(scoped()) end, desc = "Live grep" },
    { "<leader>fc", function() require("fzf-lua").grep_cword(scoped()) end, desc = "Word under cursor" },
    { "<leader>f/", pick("blines"), desc = "Search in buffer" },
    { "<leader>fb", pick("buffers"), desc = "Buffers" },
    { "<leader>fs", pick("lsp_document_symbols"), desc = "Document symbols" },
    { "<leader>fS", pick("lsp_live_workspace_symbols"), desc = "Workspace symbols" },
    { "<leader>fd", pick("diagnostics_workspace"), desc = "Diagnostics" },
    { "<leader>fh", pick("helptags"), desc = "Help tags" },
  },
  opts = {
    "default-title",
    winopts = { height = 0.8, width = 0.87, preview = { layout = "horizontal" } },
  },
}
