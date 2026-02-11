return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      qmlls = {
        cmd = { "qmlls" },
        flags = {
          debounce_text_changes = 500,
        },
      },
    },
  },
}
