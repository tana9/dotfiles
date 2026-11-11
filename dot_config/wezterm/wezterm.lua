-- =============================================================================
-- WezTerm 設定
-- =============================================================================
local wezterm = require("wezterm")
local config = wezterm.config_builder()
local act = wezterm.action

-- =============================================================================
-- 基本設定
-- =============================================================================

-- IME（日本語入力）を有効にする
config.use_ime = true
-- ベル音を無効化
config.audible_bell = "Disabled"
-- モダンなキーボードプロトコル（Neovim等でCtrl+IとTabを区別できる）
config.enable_kitty_keyboard = true
-- マウスカーソルのあるペインに自動フォーカス
config.pane_focus_follows_mouse = false

-- =============================================================================
-- 表示
-- =============================================================================

-- カラースキーム
config.color_scheme = "tokyonight-storm"

-- タブが1つのときはタブバーを非表示にする
config.hide_tab_bar_if_only_one_tab = true

-- ウィンドウの余白（上下は0、左右は8pxのみ設定）
config.window_padding = {
	top = "0px",
	left = "8px",
	right = "8px",
	bottom = "0px",
}

-- スクロールバーを表示する
config.enable_scroll_bar = true

-- カーソルスタイル
config.default_cursor_style = "SteadyBlock"

-- 非アクティブペインを暗くしてフォーカスを分かりやすくする
config.inactive_pane_hsb = {
	saturation = 0.7,
	brightness = 0.7,
}

-- タイトルバーを非表示（リサイズ枠のみ残す）
config.window_decorations = "TITLE|RESIZE"

-- 半透明設定
config.window_background_opacity = 0.7
config.win32_system_backdrop = "Acrylic"

-- =============================================================================
-- フォント
-- =============================================================================

-- UDEV Gothic 35NFLG: 半角:全角 = 3:5、Nerd Fonts対応、日本語対応
config.font = wezterm.font("UDEV Gothic 35NFLG")
config.font_size = 12

-- =============================================================================
-- ウィンドウサイズ
-- =============================================================================

config.initial_cols = 120
config.initial_rows = 30

-- =============================================================================
-- スクロールバック
-- =============================================================================

-- スクロールバックのバッファ行数
config.scrollback_lines = 10000

-- フォントサイズ変更時にウィンドウサイズを変えない
config.adjust_window_size_when_changing_font_size = false

-- =============================================================================
-- キーバインド
-- =============================================================================

config.keys = {
	-- タブ操作
	{ key = "t", mods = "CTRL|SHIFT", action = act.SpawnTab("CurrentPaneDomain") }, -- 新規タブ
	{ key = "w", mods = "CTRL|SHIFT", action = act.CloseCurrentTab({ confirm = true }) }, -- タブを閉じる
	{ key = "Tab", mods = "CTRL", action = act.ActivateTabRelative(1) }, -- 次のタブ
	{ key = "Tab", mods = "CTRL|SHIFT", action = act.ActivateTabRelative(-1) }, -- 前のタブ

	-- ペイン分割
	{ key = "d", mods = "CTRL|SHIFT", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) }, -- 左右に分割
	{ key = "e", mods = "CTRL|SHIFT", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) }, -- 上下に分割

	-- ペイン移動（CTRL+SHIFT+hjkl）
	{ key = "h", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Left") },
	{ key = "l", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Right") },
	{ key = "k", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Up") },
	{ key = "j", mods = "CTRL|SHIFT", action = act.ActivatePaneDirection("Down") },

	-- ペインリサイズモードに入る（hjklで操作、Escapeで抜ける）
	{ key = "r", mods = "CTRL|SHIFT", action = act.ActivateKeyTable({ name = "resize_pane", one_shot = false }) },

	-- 検索
	{ key = "f", mods = "CTRL|SHIFT", action = act.Search("CurrentSelectionOrEmptyString") },

	-- ペインのズームトグル
	{ key = "z", mods = "CTRL|SHIFT", action = act.TogglePaneZoomState },
}

config.key_tables = {
	resize_pane = {
		{ key = "h", action = act.AdjustPaneSize({ "Left", 5 }) },
		{ key = "l", action = act.AdjustPaneSize({ "Right", 5 }) },
		{ key = "k", action = act.AdjustPaneSize({ "Up", 5 }) },
		{ key = "j", action = act.AdjustPaneSize({ "Down", 5 }) },
		{ key = "Escape", action = act.PopKeyTable },
	},
}

-- 右クリックでクリップボードからペースト
config.mouse_bindings = {
	{
		event = { Down = { streak = 1, button = "Right" } },
		mode = "NONE",
		action = act.PasteFrom("Clipboard"),
	},
}

-- =============================================================================
-- 環境変数
-- =============================================================================

config.set_environment_variables = {
	-- WindowsでPATHが引き継がれない場合に備えて明示的に継承
	PATH = os.getenv("PATH"),
}

-- =============================================================================
-- シェル
-- =============================================================================

-- デフォルトシェル
config.default_prog = { "nu" }
config.window_close_confirmation = "NeverPrompt"

-- 起動メニューから選択できるシェル
config.launch_menu = {
	{ label = "nu",   args = { "nu" } },
	{ label = "pwsh", args = { "pwsh" } },
	{ label = "cmd",  args = { "cmd.exe" } },
}

-- =============================================================================

return config
