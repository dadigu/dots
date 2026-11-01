# Git extras (parked; enable with: parked)

alias gb='git branch'
alias gl='git log --oneline'
alias ghd='gh dash'

# Bare `git` opens lazygit; with arguments it's plain git
git() {
  if (( $# == 0 )); then lazygit
  else command git "$@"; fi
}

# Worktrees (from Omarchy): gwa <branch> creates ../<repo>--<branch> and cds into it;
# gwd (run inside such a worktree) removes it and its branch.
gwa() {
  [[ -n $1 ]] || { echo "Usage: gwa <branch>"; return 1 }
  local wt="../${PWD:t}--$1"
  git worktree add -b "$1" "$wt" || return
  (( $+commands[mise] )) && mise trust "$wt" >/dev/null 2>&1
  cd "$wt"
}
gwd() {
  local cwd=$PWD wt=${PWD:t}
  local root=${wt%%--*} branch=${wt#*--}
  [[ $root != $wt ]] || { echo "Not in a <repo>--<branch> worktree"; return 1 }
  if (( $+commands[gum] )); then gum confirm "Remove worktree and branch '$branch'?" || return
  else read -q "?Remove worktree and branch '$branch'? [y/N] " || { echo; return }; echo; fi
  cd "../$root" && command git worktree remove "$cwd" --force && command git branch -D "$branch"
}
