-- git.yazi: ファイル一覧の右側に Git の状態記号を表示
require("git"):setup({
	-- linemode 内での表示順
	order = 1500,
})

require("whoosh"):setup({
	bookmarks = {
		{ tag = "proj", path = "~/proj", key = "p" },
		{ tag = "src", path = "~/src", key = "s" },
	},
})
