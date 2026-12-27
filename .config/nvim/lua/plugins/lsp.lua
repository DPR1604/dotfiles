return {
  "neovim/nvim-lspconfig",
  dependencies = { "saghen/blink.cmp" },
  config = function()
    local capabilities = require("blink.cmp").get_lsp_capabilities()

    -- Apply blink capabilities globally to all LSP servers (Neovim 0.11+)
    vim.lsp.config("*", {
      capabilities = capabilities,
    })

    -- Enable your installed language servers
    vim.lsp.enable({
      "lua_ls",
      "pyright",
      "html",
      "cssls",
      "jsonls",
      "yamlls",
      "dockerls",
      "marksman"
    })
  end,
}

