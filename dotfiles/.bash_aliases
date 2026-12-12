alias al='cat ~/.bash_aliases'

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

alias mem='free --mega'

alias ipv4='ip -br -4 addr'
alias ipv6='ip -br -6 addr'
