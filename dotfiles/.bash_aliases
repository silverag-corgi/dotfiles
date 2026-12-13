# エイリアス一覧を出力する (説明のコメントを色付きで出力する)
al() {
    local remove_color='\x1b[00;00m'
    local comment_color='\x1b[01;34m'
    sed -E \
        -e "s/^# .*/${comment_color}&${remove_color}/" \
        -e "s/^(alias .*\S\s+)(# .*)$/\1${comment_color}\2${remove_color}/" \
        ~/.bash_aliases
}

alias sudo='sudo ' # sudo コマンドでエイリアスを使えるように設定する

# grc でコマンド出力に色を付ける (grc が無い場合は通常通り実行する)
# 対象は grc が色付けに対応しているコマンドのうち、結果を表示するだけのコマンド (/etc/profile.d/grc.sh を参考)
# 除外: head, tail, du (他の処理の部品として使うため) / diff, gcc, make, ip (独自の色付け機能があるため) など
if command -v grc >/dev/null 2>&1; then
    # echo "DBG: 'grc' is found at '$(command -v grc)'."
    for cmd in blkid df dig findmnt free id ifconfig lsblk lsof lspci mount netstat ping ps ss traceroute traceroute6; do
        alias "${cmd}"="grc -es ${cmd}"
    done
    unset cmd
else
    # echo "DBG: 'grc' is not found. Commands run without grc."
    :
fi

alias ls='ls --color=auto --time-style=+"%Y/%m/%d %H:%M:%S %Z"' # 色付きで出力し、日時の形式を変更する
alias grep='grep --color=auto'                                  # 一致した部分を色付きで出力する

alias ll='ls -AlF'
alias ld='find `pwd` -maxdepth 10 -type d -print0 | xargs -0 ls -AlFd'
alias lf='find `pwd` -maxdepth 10 -type f -print0 | xargs -0 ls -AlFd'
alias li='find `pwd` -maxdepth 10 -print0 | xargs -0 ls -AlFd'

alias c='clear'

alias h='history'

alias date='date +"%Y/%m/%d %H:%M:%S %Z"'

alias mem-mega='free --mega'    # メモリ使用量を MB (1000² バイト) 単位で出力する
alias mem-mebi='free --mebi'    # メモリ使用量を MiB (1024² バイト) 単位で出力する
alias mem-human='free -h'       # メモリ使用量を単位付き (Gi, Mi) で読みやすく出力する

alias ipv4='ip -c -br -4 addr'
alias ipv6='ip -c -br -6 addr'

alias disk-list='lsblk -e 7 -o NAME,SIZE,TYPE,FSTYPE,LABEL,MOUNTPOINTS' # ディスク構成を出力する (snap の loop を除く)
alias disk-uuid='lsblk -e 7 -o NAME,FSTYPE,LABEL,UUID'                  # パーティションの UUID を出力する (fstab 記述用)

# ll の出力の先頭列に、各アイテムの容量 (フォルダは中身を含む) を追加して出力する
# 使い方: ll-sz [フォルダ] (省略時はカレントフォルダ)
ll-sz() {
    (
        cd -- "${1:-.}" || exit
        # 左: 各アイテムの容量 / 右: ll の出力 (先頭の total 行を除く) を1行ずつ横に連結する
        paste -d ' ' \
            <(command ls -A1 | while IFS= read -r f; do printf '%5s\n' "$(command du -sh -- "$f" 2>/dev/null | cut -f1)"; done) \
            <(command ls -AlF --color=always --time-style=+"%Y/%m/%d %H:%M:%S %Z" | command tail -n +2)
        # フォルダ全体の容量 (中身を含む) を出力する
        printf '%5s 合計\n' "$(command du -sh . 2>/dev/null | cut -f1)"
    )
}
