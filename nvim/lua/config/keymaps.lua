-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("i", "<C-d>", "<Del>", { desc = "Forward delete" })
vim.keymap.set("i", "<M-BS>", "<C-w>", { remap = true, desc = "Delete previous word" })
