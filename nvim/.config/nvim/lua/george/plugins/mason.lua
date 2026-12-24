return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "neovim/nvim-lspconfig",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    require("mason").setup()
    require("mason-tool-installer").setup({
      ensure_installed = {
        "shfmt",
        "shellcheck",
        "ruff",
        "markdownlint",
        "mdformat",
        "stylua",
      },
    })
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "bashls",
        "marksman",
        "ty",
        "harper_ls",
        "tombi",
      },
      automatic_enable = false,
    })
  end,
}
