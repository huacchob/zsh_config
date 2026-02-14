# Frequently used aliases
alias update="brew update && brew upgrade && brew upgrade --cask && brew cleanup -s && brew doctor"
alias update-tools="curl -fsSL https://ollama.com/install.sh | sh && curl -sSL https://install.python-poetry.org | python3 -"

alias clear="clear && clear"
alias cp='cp -i'
alias mv='mv -i'
alias rm='rm -iv'
alias mkdir='mkdir -p'
alias ps='ps -Aj'
alias ping='ping -c 10'
alias less='less -R'
alias grep="grep ${grep_options[@]}"
alias vi="nvim"
alias vim="nvim"
alias editor="nvim"
alias cat="bat --color=always --theme=Dracula --style=full --paging=always"

alias h="history | grep "
alias p="ps aux | grep "
alias topcpu="/bin/ps -eo pcpu,pid,user,args | sort -k 1 -r | head -10"

alias f="find . | grep "
alias tree="tree -AC --filesfirst"
alias atree="tree -AC --filesfirst -a"
alias gls="ls ${ls_options[@]}"
alias ls="eza -alh"

alias dlog="docker logs -f"
alias dps="docker ps -a --format 'table {{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Ports}}'"

alias localip="ip a | grep -E 'inet .* scope global eth0'"
alias wsl="ssh huacc@192.168.86.23"
