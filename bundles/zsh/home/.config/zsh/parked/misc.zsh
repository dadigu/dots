# Misc (parked; enable with: parked)

alias h='cd $HOME'
alias dotf='cd $DOTFILES_PATH'
alias please='sudo $(fc -ln -1)'          # rerun previous command with sudo
alias weather='curl -4 "https://wttr.in/?M"'
alias zsh_stats="history 1 | awk '{CMD[\$2]++;count++;} END { for (a in CMD) print CMD[a] \" \" CMD[a]/count*100 \"% \" a;}' | grep -v './' | column -c3 -s ' ' -t | sort -nr | nl | head -n10"

# cd and list
cx() { cd "$@" && eza --long --no-user --all --icons=auto --group-directories-first; }

# fzf-pick a subdirectory and cd into it
fcd() { local d; d=$(find . -type d -not -path '*/.*' | fzf) && cd "$d" && eza --long --no-user --all --icons=auto; }

# touch that creates parent directories
mktouch() {
  (( $# )) || { echo "Usage: mktouch <file>…"; return 1 }
  local f; for f in "$@"; do mkdir -p -- "${f:h}" && touch -- "$f"; done
}

# After a pull/merge: run a command if a file changed. Usage: check_run package-lock.json "npm ci"
check_run() {
  git diff-tree -r --name-only --no-commit-id ORIG_HEAD HEAD | grep --quiet "$1" && eval "$2"
}

# yazi: cd to the directory you quit in (q), exit normally with Q
y() {
  local tmp cwd
  tmp="$(mktemp -t yazi-cwd.XXXXXX)"
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [[ -n $cwd && $cwd != $PWD ]]; then builtin cd -- "$cwd"; fi
  rm -f -- "$tmp"
}

# One-shot Claude prompt
clq() { claude --print "$*"; }
