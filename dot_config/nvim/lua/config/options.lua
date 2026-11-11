-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.o.guifont = "UDEV Gothic 35JPDOC:h12"
vim.o.helplang = "ja"

-- IME をノーマルモードで自動オフ
vim.o.iminsert = 0
vim.o.imsearch = -1

-- Neovide 設定
if vim.g.neovide then
  vim.g.neovide_input_ime = true
  vim.g.neovide_opacity = 0.9
  vim.g.neovide_cursor_animation_length = 0.08
  vim.g.neovide_cursor_trail_size = 0.5
  vim.g.neovide_scroll_animation_length = 0.2
  vim.g.neovide_padding_top = 4
  vim.g.neovide_padding_bottom = 4
  vim.g.neovide_padding_left = 4
  vim.g.neovide_padding_right = 4

  -- スケール（フォントサイズ変更用）
  vim.g.neovide_scale_factor = 1.0

  -- カーソルエフェクト
  vim.g.neovide_cursor_vfx_mode = "railgun"
  vim.g.neovide_cursor_vfx_opacity = 200.0
  vim.g.neovide_cursor_vfx_particle_lifetime = 1.2
  vim.g.neovide_cursor_vfx_particle_density = 7.0

  -- テキストガンマ（日本語フォントの視認性向上）
  vim.g.neovide_text_gamma = 0.0
  vim.g.neovide_text_contrast = 0.5

  -- IME preedit 表示は neov-ime.nvim（lua/plugins/custom.lua）が担当
end
