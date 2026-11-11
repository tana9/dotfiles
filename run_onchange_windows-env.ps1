# chezmoi apply 時に Windows のユーザー環境変数を設定する
# この内容が変わったときだけ再実行される (run_onchange_)

$vars = @{
    # 共通ページャ (gh / chezmoi / delta などが参照)
    'PAGER'           = 'ov'
    # Scoop の BAT_CONFIG_DIR (apps\bat\current) より優先させ、chezmoi 管理下の設定を使う
    'BAT_CONFIG_PATH' = "$env:APPDATA\bat\config"
}

foreach ($name in $vars.Keys) {
    [Environment]::SetEnvironmentVariable($name, $vars[$name], 'User')
    Write-Host "set $name=$($vars[$name])"
}
