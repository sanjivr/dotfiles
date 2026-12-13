alias c='clear'

if [ `which vim > /dev/null 2>&1` ]
then
    alias vi='vim'
fi
alias mygit='cd ~/git/sanjivr'
alias gb='git --no-pager branch'

alias tmux='tmux -u'

alias ls='eza'
alias l='eza -l --sort=modified'
alias la='eza -la  --sort=modified'
alias lh='eza -d .*'

