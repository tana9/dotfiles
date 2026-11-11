def pkill [name: string, --force (-f)] {
    let escaped = ($name | str replace --all --regex '[.+*?^${}()|\[\]\\]' '\$0')
    # 自分自身（実行中の nu）は対象から除外する
    let matches = ps | where name =~ $"\(?i)($escaped)" and pid != $nu.pid
    if ($matches | is-empty) {
        print $"No processes matched: ($name)"
        return
    }
    $matches | select pid name | print
    if not $force {
        let answer = (input "Kill these processes? [y/N] ")
        if ($answer | str lowercase) != "y" { return }
    }
    for p in $matches {
        print $"Killing ($p.name) \(pid ($p.pid))"
        # 1 件失敗しても残りの処理を続ける
        try { kill $p.pid } catch {|e| print -e $"  failed: ($e.msg)" }
    }
}
