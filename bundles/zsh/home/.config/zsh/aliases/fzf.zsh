# fzf

# Previews for the built-in widgets: Ctrl-T → file via bat, Alt-C → dir tree via eza
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

_fzf_comprun() {
  local command=$1; shift
  case $command in
    cd) fzf "$@" --preview 'eza --tree --color=always {} | head -200' ;;
    *)  fzf "$@" ;;
  esac
}

# Fuzzy-search active aliases; the chosen one is put on the prompt
fzfalias() {
  local selected
  selected=$(alias | awk -F'=' '{gsub(/'\''/, ""); gsub(/"/, ""); print $1 "\t" $2}' |
    fzf --delimiter="\t" --with-nth=1,2 --height=50%) || return
  print -z -- "${selected%%$'\t'*}"
}
alias ag='fzfalias'
