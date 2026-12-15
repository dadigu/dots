# zsh reads $ZDOTDIR/.zshenv instead of ~/.zshenv when ZDOTDIR is already in the environment
# (inherited from a parent shell or a terminal app); load the real one either way.
[[ -r $HOME/.zshenv ]] && source $HOME/.zshenv
