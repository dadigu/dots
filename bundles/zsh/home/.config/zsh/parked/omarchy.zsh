# Omarchy's bash helpers (parked; enable with: parked)
#
# Most run Omarchy's own bash functions through bash, so they stay in sync with
# Omarchy updates. Omarchy's worktree helpers (ga/gd) are in parked/git.zsh as gwa/gwd.

# _omarchy_bash <fns file> <function> [args…]
_omarchy_bash() { bash -c 'source "$OMARCHY_PATH/default/bash/fns/$1" && "$2" "${@:3}"' _ "$@"; }

# Compression
compress()   { _omarchy_bash compression compress "$@"; }
alias decompress='tar -xzf'

# Drives
iso2sd()       { _omarchy_bash drives iso2sd "$@"; }       # write an ISO to an SD card/USB stick
format-drive() { _omarchy_bash drives format-drive "$@"; } # wipe + single exFAT partition

# herdr layouts (run inside herdr)
hdl()  { _omarchy_bash herdr hdl "$@"; }   # editor + AI + terminal: hdl <c|cx|codex|…> [second_ai]
hds()  { _omarchy_bash herdr hds "$@"; }   # editor, diff watch, terminal, opencode
hdlm() { _omarchy_bash herdr hdlm "$@"; }  # one hdl tab per subdirectory (needs hdl enabled)
hsl()  { _omarchy_bash herdr hsl "$@"; }   # grid of N panes running the same command

# tmux layouts (run inside tmux)
tdl() { _omarchy_bash tmux tdl "$@"; }
tds() { _omarchy_bash tmux tds "$@"; }

# rsync-on-change watchers
rsw() { _omarchy_bash rsyncing rsw "$@"; }  # rsw <src> <dest>: sync now + on every change
lsw() { _omarchy_bash rsyncing lsw "$@"; }  # list watchers
dsw() { _omarchy_bash rsyncing dsw "$@"; }  # stop watchers

# SSH port forwarding
fip() { _omarchy_bash ssh-port-forwarding fip "$@"; }  # fip <host> <port>…
dip() { _omarchy_bash ssh-port-forwarding dip "$@"; }  # dip <port>…
lip() { _omarchy_bash ssh-port-forwarding lip "$@"; }  # list forwards

# ssh that resets the terminal and reconnects when an interactive session drops
ssh() { _omarchy_bash ssh-reconnect ssh "$@"; }

# fzf with bat preview; open the pick in $EDITOR; scp a recent file somewhere
alias ff="fzf --preview 'bat --style=numbers --color=always {}'"
eff() { local f; f=$(fzf --preview 'bat --style=numbers --color=always {}') && $EDITOR "$f"; }
sff() {
  (( $# )) || { echo "Usage: sff <destination> (e.g. sff host:/tmp/)"; return 1 }
  local file
  file=$(find . -type f -printf '%T@\t%p\n' | sort -rn | cut -f2- | fzf --preview 'bat --style=numbers --color=always {}') && scp "$file" "$1"
}
