local M = {}

M.languages = {
  "vim",
  "vimdoc",
  "lua",
  "python",
  "bash",
  "latex",
  "ledger",
  "markdown",
  "markdown_inline",
  "yaml",
  "html",
  "toml",
}

function M.setup()
  vim.treesitter.language.register("markdown", "vimwiki")
  vim.treesitter.language.register("markdown", "quarto")

  local augroup = vim.api.nvim_create_augroup("treesitter_start", { clear = true })
  vim.api.nvim_create_autocmd("FileType", {
    group = augroup,
    callback = function(args)
      local bufnr = args.buf
      if vim.treesitter.highlighter.active[bufnr] then
        return
      end
      local lang = vim.treesitter.language.get_lang(vim.bo[bufnr].filetype)
      if lang and vim.tbl_contains(M.languages, lang) then
        pcall(vim.treesitter.start, bufnr, lang)
      end
    end,
  })
end

return M
