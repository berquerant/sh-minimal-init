export SH_MINIMAL_INIT_ROOT="$(readlink "${HOME}/sh-minimal-init")"
. "${SH_MINIMAL_INIT_ROOT}/common.sh"
ulimit -n 65535
# EDITOR_EMACS: emacs for editor command
export EDITOR="${EDITOR_EMACS:-emacs}"

#
# emacs
#
export EMACSD="${HOME}/.emacs.d"

#
# history
#
export HISTSIZE=10000
if [ -n "${ZSH_VERSION:-}" ]; then
  export HISTFILE=~/.history_zsh
else
  export HISTFILE=~/.bash_history
fi
export SAVEHIST=1000000
export LESSHISTFILE=- # no histories for less

#
# aliases
#
alias e='${EDITOR_EMACS:-emacs}'
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
alias watch='watch -cd'
alias less='less -R'
if [ -n "${ZSH_VERSION:-}" ]; then
  alias history='history -t "%F %T"'
fi
alias l='ls -la'
alias t='cat'
alias y='echo'
alias v='vim'
alias f='less'
alias fn='less -N'
alias j='tail -F'
if which gdate >/dev/null 2>&1; then
  alias date='gdate'
fi
if which gsed >/dev/null 2>&1; then
  alias sed='gsed'
fi
if [ "$(uname)" = "Darwin" ]; then
  alias pc='pbcopy'
  alias pp='pbpaste'
  alias ldd='otool -L'
fi

#
# git
#
export GIT_EDITOR="${EDITOR_EMACS:-emacs}"
alias g='git'
alias a='g a'
alias b='g b'
alias c='g c'
alias cb='c -b'
alias cc='c -'
alias d='g d'
alias ds='g ds'
alias m='g cm'
alias mm='m -m'
alias s='g s'
alias gg='g g'
alias p='g p'
groot() {
  cd "$(git root)" || return 1
}
gcommon() {
  cd "$(dirname "$(git rev-parse --git-common-dir)")" || return 1
}

#
# time
#
export DATETIME_FORMAT="%Y-%m-%d %H:%M:%S"
# print datetime as human readable format
# datetime [TIMESTAMP]
datetime() {
  if [ $# -eq 0 ]; then
    date "+$DATETIME_FORMAT"
  else
    date -d "@$1" "+$DATETIME_FORMAT"
  fi
}

# print timestamp
# timestamp [DATETIME]
timestamp() {
  if [ $# -eq 0 ]; then
    date +%s
  else
    date -d "$1" +%s
  fi
}

# print datetime sequence
# dateseq START_DATETIME N UNIT
dateseq() {
  local -r num="${1:-3}"
  local -r start="${2:-$(datetime)}"
  local unit="day"
  if [ $# -ge 3 ]; then
    unit="$3"
  fi
  seq 0 $(expr "$num" - 1) | while read -r n; do date -d "${start} ${n} ${unit}" "+${DATETIME_FORMAT}"; done
}

#
# tmux
#
alias tmux='tmux -2'
alias ta='tmux a -t'
alias tkill='tmux kill-server'
