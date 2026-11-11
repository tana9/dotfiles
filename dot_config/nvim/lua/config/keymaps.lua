-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Neovide: フォントスケール変更 / フルスクリーン切り替え
if vim.g.neovide then
  local function change_scale(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + delta
  end
  vim.keymap.set("n", "<C-=>", function()
    change_scale(0.1)
  end, { desc = "Neovide: スケールアップ" })
  vim.keymap.set("n", "<C-->", function()
    change_scale(-0.1)
  end, { desc = "Neovide: スケールダウン" })
  vim.keymap.set("n", "<C-0>", function()
    vim.g.neovide_scale_factor = 1.0
  end, { desc = "Neovide: スケールリセット" })
  vim.keymap.set("n", "<F11>", function()
    vim.g.neovide_fullscreen = not vim.g.neovide_fullscreen
  end, { desc = "Neovide: フルスクリーン切り替え" })
end
