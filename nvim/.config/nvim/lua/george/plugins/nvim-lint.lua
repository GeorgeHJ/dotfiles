return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile", "InsertLeave" },
  config = function()
    local lint = require("lint")
    lint.linters_by_ft = {
      markdown = { "markdownlint" },
      vimwiki = { "markdownlint" },
      ledger = { "hledger" },
      sh = { "shellcheck" },
    }
    local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "TextChanged", "InsertLeave" }, {
      group = lint_augroup,
      callback = function()
        if vim.bo.buftype == "help" then
      return
    end
        require("lint").try_lint()
      end,
    })
  end,
}
