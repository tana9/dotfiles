return {
  -- East Asian Ambiguous 文字幅の調整
  {
    "delphinus/cellwidths.nvim",
    config = function()
      require("cellwidths").setup({ name = "default" })
    end,
  },

  -- <leader>aa は claudecode（diff 承認）を優先し、CopilotChat トグルは <leader>aA へ移動
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    keys = function(_, keys)
      keys = vim.tbl_filter(function(k)
        return k[1] ~= "<leader>aa"
      end, keys)
      table.insert(keys, {
        "<leader>aA",
        function()
          return require("CopilotChat").toggle()
        end,
        desc = "Toggle (CopilotChat)",
        mode = { "n", "x" },
      })
      return keys
    end,
  },

  -- 日本語ヘルプ
  {
    "vim-jp/vimdoc-ja",
    ft = "help",
    build = "git restore doc/tags-ja",
  },

  -- Neovide IME preedit（変換中文字列）表示
  -- Neovide 判定・自動 setup はプラグイン側（plugin/neov-ime.lua）が行う
  { "sevenc-nanashi/neov-ime.nvim", lazy = false },

  -- IME 自動切り替え（Neovide 用。zenhan で IME をオン/オフ）
  -- 依存: scoop install zenhan
  {
    "keaising/im-select.nvim",
    event = "InsertEnter",
    -- cond だと非 Neovide 起動時に lazy-lock.json から外れるため config 内で判定する
    config = function(_, opts)
      if vim.g.neovide and vim.fn.executable("zenhan") == 1 then
        require("im_select").setup(opts)
      end
    end,
    opts = {
      default_command = "zenhan",
      default_im_select = "0", -- 0 = IME オフ
      set_default_events = { "VimEnter", "FocusGained", "InsertLeave", "CmdlineLeave" },
      set_previous_events = { "InsertEnter" }, -- 挿入モード復帰時に直前の IME 状態を復元
      async_switch_im = true,
    },
  },
}
