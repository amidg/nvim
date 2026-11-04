-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Prefer the git repo root for LazyVim.root(), so the explorer and pickers
-- open at the repo root instead of an LSP/lua subdirectory.
vim.g.root_spec = { { ".git" }, "lsp", "cwd" }
