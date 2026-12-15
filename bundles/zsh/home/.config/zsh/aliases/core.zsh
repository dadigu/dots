# Core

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

alias please='sudo $(fc -ln -1)'   # rerun the previous command with sudo
alias weather='curl -4 "https://wttr.in/?M"'
alias dot='cd $DOTFILES_PATH'
