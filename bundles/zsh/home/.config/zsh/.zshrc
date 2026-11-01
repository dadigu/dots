# zsh config, managed by ~/dotfiles (bundles/zsh)
#
# Load order:
#   os/<os>.zsh      paths, env, plugin locations (arch | macos)
#   options, history, completion
#   plugins + integrations (vi-mode first, syntax highlighting last)
#   keybindings
#   aliases/*.zsh    always on
#   parked/*.zsh     only what's listed in parked/enabled (browse with: parked)

# ── OS specifics ─────────────────────────────────────────────────────────────
case $OSTYPE in
  darwin*) _os=macos ;;
  *)       [[ -f /etc/arch-release ]] && _os=arch || _os=linux ;;
esac
[[ -r $ZDOTDIR/os/$_os.zsh ]] && source $ZDOTDIR/os/$_os.zsh

# ── Options ──────────────────────────────────────────────────────────────────
setopt appendhistory sharehistory
setopt hist_ignore_space hist_ignore_all_dups hist_save_no_dups hist_ignore_dups
setopt hist_find_no_dups hist_reduce_blanks
setopt interactive_comments

# ── History (state, kept outside the repo) ───────────────────────────────────
[[ -d $XDG_STATE_HOME/zsh ]] || mkdir -p $XDG_STATE_HOME/zsh
HISTFILE=$XDG_STATE_HOME/zsh/history
HISTSIZE=10000
SAVEHIST=10000

# ── Completion (cache kept outside the repo) ─────────────────────────────────
[[ -d $XDG_CACHE_HOME/zsh ]] || mkdir -p $XDG_CACHE_HOME/zsh
autoload -Uz compinit
compinit -d $XDG_CACHE_HOME/zsh/zcompdump
zstyle ':completion:*' cache-path $XDG_CACHE_HOME/zsh/zcompcache
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu select
zmodload zsh/complist
(( $+functions[_os_after_compinit] )) && _os_after_compinit

# ── Plugins + integrations ───────────────────────────────────────────────────
# _plugin <name> <file>: source the first match in $_zsh_plugin_dirs (set by os/*.zsh)
_plugin() {
  local dir
  for dir in $_zsh_plugin_dirs; do
    [[ -r $dir/$1/$2 ]] && { source $dir/$1/$2; return 0 }
  done
  print -u2 "zsh: plugin $1 not found (looked in: $_zsh_plugin_dirs)"
  return 1
}

# vi-mode first, initialised immediately so the keybindings below stick
ZVM_INIT_MODE=sourcing
_plugin zsh-vi-mode zsh-vi-mode.plugin.zsh

(( $+commands[mise] ))     && eval "$(mise activate zsh)"
(( $+commands[zoxide] ))   && eval "$(zoxide init zsh --cmd cd)"
(( $+commands[fzf] ))      && source <(fzf --zsh)
(( $+commands[starship] )) && eval "$(starship init zsh)"

_plugin zsh-autosuggestions zsh-autosuggestions.zsh

# ── Keybindings ──────────────────────────────────────────────────────────────
# Up/Down: search history for what's typed so far
bindkey -M viins '^[[A' history-search-backward '^[OA' history-search-backward
bindkey -M viins '^[[B' history-search-forward  '^[OB' history-search-forward
# Shift+Tab: accept autosuggestion
bindkey -M viins '^[[Z' autosuggest-accept
# vi keys in the completion menu
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history

# ── Aliases + functions ──────────────────────────────────────────────────────
for _f in $ZDOTDIR/aliases/*.zsh(N); do source $_f; done
unset _f
source $ZDOTDIR/lib/parked.zsh

# Syntax highlighting must be last
_plugin zsh-syntax-highlighting zsh-syntax-highlighting.zsh
