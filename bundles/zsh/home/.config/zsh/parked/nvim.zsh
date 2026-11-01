# Neovim extras (parked; enable with: parked)

# Pick a Neovim config from ~/.config/nvim-* and start nvim with it
nn() {
  local config
  config=$(fd --max-depth 1 --glob 'nvim-*' ~/.config | fzf --prompt="Neovim Configs > " --height=~50% --layout=reverse --border --exit-0)
  [[ -n $config ]] || { echo "No config selected"; return }
  NVIM_APPNAME=$(basename $config) nvim "$@"
}

# Open every file with uncommitted changes in neovim (tabs by default; `ng -O` for vsplits)
ng() {
  local -a files=("${(@f)$(git diff --name-only; git ls-files --others --exclude-standard)}")
  files=(${files:#})
  (( ${#files} )) || { echo "No changed files"; return }
  nvim "${@:--p}" "${files[@]}"
}
