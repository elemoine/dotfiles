-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.mapleader = ","

vim.opt.clipboard = "unnamedplus"

vim.opt.textwidth = 80
vim.opt.colorcolumn = "88"

vim.opt.winbar = "%=%m %f"

-- Monorepo: the Python LSP roots on the nearest pyproject.toml (e.g. apps/monolith),
-- which would scope <leader>ff to a single app. Prefer the git repo root.
vim.g.root_spec = { { ".git" }, "cwd" }

vim.g.lazyvim_python_lsp = "ty"
vim.g.lazyvim_python_ruff = "ruff"

vim.keymap.set("n", "<leader>fy", function()
  local relative_path = vim.fn.expand("%:.")
  vim.fn.setreg("+", relative_path)
  print("Copied path: " .. relative_path)
end, { desc = "Copy file path to clipboard" })
