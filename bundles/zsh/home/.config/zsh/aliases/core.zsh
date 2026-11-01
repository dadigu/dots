# Core: always on

alias src='source $ZDOTDIR/.zshrc'
alias c='clear'
alias x='exit'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'

if (( $+commands[eza] )); then
  alias ls='eza --icons=auto --group-directories-first'
  alias la='ls --long --no-user --all'
  alias lt='ls --tree --all'
fi

alias grep='grep --color'
