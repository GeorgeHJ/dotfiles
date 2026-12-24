vim.api.nvim_create_augroup("LSP", { clear = true })
vim.api.nvim_create_autocmd({ "LspAttach" }, {
  group = "LSP",
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    local bufnr = args.buf
    if vim.bo[bufnr].buftype == 'help' then
      return
    end

    if client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
    end

    if vim.b[bufnr].lsp_keymaps_set then
      return
    end

    local ok_tb, tb = pcall(require, "telescope.builtin")
    local ok_ta, ta = pcall(require, "tiny-code-action")
    local ok_wk, wk = pcall(require, "which-key")
    if not (ok_tb and ok_ta and ok_wk) then return end

    local l = vim.lsp.buf
    wk.add({
      {
        mode = { "n" },
        -- Normal mode mappings
        { "K", l.hover, desc = "Hover", buffer = bufnr },
        { "grn", l.rename, desc = "Rename", buffer = bufnr },
        { "<leader>oi", desc = "Toggle Inlay Hints",
          callback = function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
          end,
           buffer = bufnr  },
        -- Telescope integration mappings
        { "gd", tb.lsp_definitions, desc = "Go to Definition", buffer = bufnr },
        { "gD", tb.lsp_declarations, desc = "Go to Declaration", buffer = bufnr },
        { "grt", tb.lsp_type_definitions, desc = "Go to Type Definition", buffer = bufnr },
        { "grr", tb.lsp_references, desc = "Find references", buffer = bufnr },
        { "gri", tb.lsp_implementations, desc = "Go to Implementation", buffer = bufnr },
        { "gO", tb.lsp_document_symbols, desc = "Document symbols", buffer = bufnr },
      },
      {
        -- Code actions
        mode = { "n", "v" },
        { "gra", ta.code_action, desc = "Code Action", buffer = bufnr },
      },
    })
    vim.b[bufnr].lsp_keymaps_set = true
  end,
})
vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
  offset_encoding = "utf-8",
})

vim.lsp.enable("lua_ls")
vim.lsp.enable("ruff")
vim.lsp.enable("ty")
vim.lsp.enable("bashls")
vim.lsp.enable("marksman")
vim.lsp.enable("harper_ls")
vim.lsp.enable("tombi")
