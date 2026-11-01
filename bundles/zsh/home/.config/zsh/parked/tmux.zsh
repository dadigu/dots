# tmux (parked; enable with: parked). tma uses tms, so enable both.

# New session, optionally named. Inside tmux: create a sibling and switch to it.
tm() {
  if [[ -n $TMUX ]]; then
    local s
    if [[ -n $1 ]]; then tmux new -d -s "$1" && tmux switch-client -t "$1"
    else s=$(tmux new -d -P -F '#{session_name}') && tmux switch-client -t "$s"; fi
  else
    if [[ -n $1 ]]; then tmux new -s "$1"; else tmux; fi
  fi
}

# Fuzzy session picker (attaches directly when there's only one)
tms() {
  local sessions count session
  sessions=$(tmux list-sessions -F '#{session_name}' 2>/dev/null) || { echo "No tmux sessions running" >&2; return 1 }
  count=$(grep -c . <<<"$sessions")
  if (( count == 1 )); then session=$sessions
  else
    session=$(tmux list-sessions -F "#{session_name}"$'\t'"#{session_windows}w"$'\t'"#{session_path}"$'\t'"#{?session_attached,(attached),}" |
      column -t -s $'\t' | fzf --height 40% --reverse | awk '{print $1}') || return
    [[ -n $session ]] || return
  fi
  if [[ -n $TMUX ]]; then tmux switch-client -t "$session"; else tmux attach-session -t "$session"; fi
}

# Attach by name, or pick
tma() { if [[ -n $1 ]]; then tmux attach-session -t "$1"; else tms; fi; }

alias tmls='tmux list-sessions'
alias tmn='tmux new -s'
alias tmd='tmux detach-client'
alias tmks='tmux kill-session'
alias tmdie='tmux kill-server'
alias tmrn='tmux rename-session'
alias tmsw='tmux switch-client -t'
alias tmnw='tmux new-window'
alias tmlw='tmux list-windows'
