local fold_augroup = vim.api.nvim_create_augroup("folds", { clear = true })
-- Treesitter folding setup (runs before loadview)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "python", "markdown", "lua", "sh", "bash" },
  group = fold_augroup,
  callback = function()
    vim.opt_local.foldmethod = "expr"
    vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
    vim.opt_local.foldenable = true
  end,
})

local function should_manage_view(bufnr)
  if vim.bo[bufnr].buftype ~= "" then
    return false
  end
  if vim.api.nvim_buf_get_name(bufnr) == "" then
    return false
  end
  local ft = vim.bo[bufnr].filetype
  return ft ~= "gitcommit" and ft ~= "gitrebase"
end

-- Save folds on close
vim.api.nvim_create_autocmd({ "BufWinLeave" }, {
  pattern = { "*" },
  group = fold_augroup,
  desc = "save view (folds), when closing file",
  callback = function(args)
    if should_manage_view(args.buf) then
      vim.cmd("silent! mkview")
    end
  end,
})

-- Load folds on open
vim.api.nvim_create_autocmd({ "BufWinEnter" }, {
  pattern = { "*" },
  group = fold_augroup,
  desc = "load view (folds), when opening file",
  callback = function(args)
    if should_manage_view(args.buf) then
      vim.cmd("silent! loadview")
    end
  end,
})
local nolist_augroup = vim.api.nvim_create_augroup("nolist", { clear = true })
-- Disable list mode for special buffer types
vim.api.nvim_create_autocmd("FileType", {
  pattern = {
    "qf",          -- quickfix/location list
    "help",        -- help pages
    "man",         -- man pages
    "lspinfo",     -- LSP info
    "checkhealth", -- health check
    "TelescopePrompt",
    "NvimTree",
    "toggleterm",
  },
  group = nolist_augroup,
  callback = function()
    vim.opt_local.list = false
  end,
})
