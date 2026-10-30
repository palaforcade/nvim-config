return {
  "saghen/blink.cmp",
  event = "InsertEnter",
  version = "1.*",
  opts = {
    keymap = { preset = "default" },
    completion = {
      documentation = { auto_show = true },
      menu = { border = "rounded" },
    },
    signature = { window = { border = "rounded" } },
    sources = {
      default = { "lsp", "path", "buffer" },
    },
  },
}
