# nvim

alias n='nvim'

# fzf-pick a file (respects .gitignore) and open it in neovim, with a bat preview
nf() {
  local f
  f=$(fd --type f --hidden --exclude .git \
       | fzf --height=~50% --reverse --border \
             --preview 'bat --color=always --style=numbers --line-range=:200 {}') || return
  [[ -n $f ]] && nvim "$f"
}

# Open every file with uncommitted changes in neovim (tabs by default; `ng -O` for vsplits)
ng() {
  local -a files=("${(@f)$(git diff --name-only; git ls-files --others --exclude-standard)}")
  files=(${files:#})
  (( ${#files} )) || { echo "No changed files"; return }
  nvim "${@:--p}" "${files[@]}"
}
