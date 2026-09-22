local parsers = {
  "lua",
  "vim",
  "vimdoc",
  "query",
  "c",
  "javascript",
  "typescript",
  "tsx",
  "prisma",
  "python",
  "markdown",
  "markdown_inline",
  "hcl",
  "terraform",
  "sql",
  "jinja",
  "jinja_inline",
}

-- filetypes whose treesitter language name differs from the filetype
local ft_overrides = {
  help = "vimdoc",
  typescriptreact = "tsx",
  javascriptreact = "javascript",
  ["terraform-vars"] = "terraform",
  -- dbt models are Jinja templates; SQL comes back in via an injection query
  sql = "jinja",
}

local filetypes = vim.list_extend(vim.tbl_keys(ft_overrides), {
  "lua",
  "vim",
  "query",
  "c",
  "javascript",
  "typescript",
  "prisma",
  "python",
  "markdown",
  "hcl",
  "terraform",
})

return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    require("nvim-treesitter").install(parsers)

    for ft, lang in pairs(ft_overrides) do
      vim.treesitter.language.register(lang, ft)
    end

    local group = vim.api.nvim_create_augroup("treesitter_start", { clear = true })

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = filetypes,
      callback = function(ev)
        local is_dbt_sql = vim.bo[ev.buf].filetype == "sql"
        if is_dbt_sql then
          -- dbtpal ships a regex SQL syntax that fights the Jinja parser
          vim.bo[ev.buf].syntax = ""
        end
        pcall(vim.treesitter.start)
        -- the Jinja parser has no indents query, so leave sql on its default
        if not is_dbt_sql then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })

    -- Buffers opened from the command line get their FileType before this
    -- plugin's config runs, so replay the autocmd for them.
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) then
        vim.api.nvim_exec_autocmds("FileType", { group = group, buffer = buf })
      end
    end
  end,
}
