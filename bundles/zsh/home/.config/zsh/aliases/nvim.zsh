# Neovim: always on

alias n='nvim'

# fzf-pick a file (respects .gitignore) and open it in neovim, with a bat preview
nf() {
  local f
  f=$(fd --type f --hidden --exclude .git \
       | fzf --height=~50% --reverse --border \
             --preview 'bat --color=always --style=numbers --line-range=:200 {}') || return
  [[ -n $f ]] && nvim "$f"
}
