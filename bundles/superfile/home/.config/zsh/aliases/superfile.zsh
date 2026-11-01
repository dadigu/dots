# superfile (bundles/superfile): Q quits and cds the shell to superfile's last directory.
spf() {
  # superfile writes it to $XDG_STATE_HOME/superfile (macOS without XDG vars: Application Support)
  if [[ -n "$XDG_STATE_HOME" || "$OSTYPE" != darwin* ]]; then
    export SPF_LAST_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/superfile/lastdir"
  else
    export SPF_LAST_DIR="$HOME/Library/Application Support/superfile/lastdir"
  fi
  command spf "$@"
  if [[ -f "$SPF_LAST_DIR" ]]; then
    source "$SPF_LAST_DIR"
    rm -f -- "$SPF_LAST_DIR"
  fi
}
