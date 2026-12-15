# Managed by dots (bundles/zsh). Read by every zsh, interactive or not.

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
# Where this repo lives: wherever `dots` linked itself from (clone it anywhere)
if [[ -L $HOME/.local/bin/dots ]]; then
  export DOTFILES_PATH="${$(readlink $HOME/.local/bin/dots):h}"
else
  export DOTFILES_PATH="$HOME/dots"
fi

export EDITOR="nvim"
export VISUAL="nvim"
export KEYTIMEOUT=1

# Omarchy: OMARCHY_PATH + PATH (mise shims, ~/.local/bin), same as its bash setup
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && emulate sh -c '. /usr/share/omarchy/default/bash/env-bootstrap'

# macOS
if [[ $OSTYPE == darwin* ]]; then
  export SHELL_SESSIONS_DISABLE=1          # stop Terminal.app writing .zsh_sessions into $ZDOTDIR
  export DOCKER_DEFAULT_PLATFORM=linux/amd64
fi

typeset -U path                            # no duplicate PATH entries
path=("$HOME/.local/bin" $path)
# bun global installs (bun add -g): ~/.bun/bin, or under XDG_CACHE_HOME when that is set
for _d in $XDG_CACHE_HOME/.bun/bin $HOME/.bun/bin; do [[ -d $_d ]] && path=($_d $path); done; unset _d
[[ -r "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"
