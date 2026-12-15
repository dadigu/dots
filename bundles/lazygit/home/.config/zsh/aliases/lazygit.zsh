# lazygit

alias lg='lazygit'

# bare git opens lazygit
git() {
  if (( $# == 0 )); then lazygit
  else command git "$@"; fi
}
