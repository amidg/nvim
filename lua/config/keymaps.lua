-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>tc", function()
  vim.cmd.colorscheme(vim.g.colors_name == "catppuccin-macchiato" and "catppuccin-latte" or "catppuccin-macchiato")
end, { desc = "Toggle catppuccin light/dark" })

vim.keymap.set("n", "<leader>te", function()
  vim.g.everforest_background = vim.g.everforest_background == "3" and "2" or "3"
  vim.cmd.colorscheme("everforest")
end, { desc = "Toggle everforest hard dark / light" })
