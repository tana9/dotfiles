# env.nu
#
# config.nu より先に読み込まれる環境変数設定ファイル。
# PATH やエディタなど、起動時に必要な環境変数を定義する。


# PATH
# git の usr/bin を先頭に置くのは意図的（fzf 統合の `sh -c` などで Unix 版コマンドを使うため）。
# その結果 find / sort などは Windows 版より Unix 版が優先される。
# path expand で区切り文字（/ と \）を揃えてから重複を除く。空要素は path expand でカレントになるため先に除外。
$env.PATH = ($env.PATH | split row (char esep) | prepend [
    ($env.USERPROFILE | path join "scoop" "shims")
    ($env.USERPROFILE | path join "scoop" "apps" "git" "current" "usr" "bin")
] | where { $in | is-not-empty } | each { path expand --no-symlink } | uniq --ignore-case)

# エディタ
$env.EDITOR = "nvim"
$env.VISUAL = "nvim"

# ページャー
$env.LESS = "-R -i -F"

