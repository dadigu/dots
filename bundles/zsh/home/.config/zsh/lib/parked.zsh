# parked: aliases and functions that live in $ZDOTDIR/parked/*.zsh but are only
# active when their name is listed in $ZDOTDIR/parked/enabled.
#
#   parked                 browse with fzf (preview); Enter toggles on/off
#   parked list            list everything (● on, ○ off)
#   parked enable <name>…  / parked disable <name>…
#
# Changes apply to the current shell immediately and are saved to parked/enabled.
# Rules for parked files: define only aliases and functions (no top-level side
# effects); names starting with "_" are helpers and always stay defined.

typeset -g  _parked_dir=$ZDOTDIR/parked
typeset -g  _parked_enabled=$_parked_dir/enabled
typeset -ga _parked_items     # "a:name" (alias) or "f:name" (function)
typeset -gA _parked_file      # name → file it lives in
typeset -gi _parked_indexed=0

_parked_on() { # print enabled names
  [[ -r $_parked_enabled ]] || return 0
  local line
  for line in "${(@f)$(<$_parked_enabled)}"; do
    line=${line%%\#*}; line=${line//[[:space:]]/}
    [[ -n $line ]] && print -r -- $line
  done
}

# Source all parked files, then remove everything not enabled.
# The first run records which names each file defines.
_parked_apply() {
  local file n
  local -a a0 f0 now on
  for file in $_parked_dir/*.zsh(N); do
    if (( ! _parked_indexed )); then a0=(${(k)aliases}); f0=(${(k)functions}); fi
    source $file
    if (( ! _parked_indexed )); then
      now=(${(k)aliases})
      for n in ${now:|a0}; do _parked_items+=(a:$n); _parked_file[$n]=${file:t}; done
      now=(${(k)functions})
      for n in ${now:|f0}; do
        [[ $n == _* ]] && continue
        _parked_items+=(f:$n); _parked_file[$n]=${file:t}
      done
    fi
  done
  _parked_indexed=1

  on=("${(@f)$(_parked_on)}")
  local it
  for it in $_parked_items; do
    n=${it#?:}
    (( ${on[(Ie)$n]} )) && continue
    if [[ $it == a:* ]]; then unalias -- $n 2>/dev/null; else unfunction -- $n 2>/dev/null; fi
  done
}

_parked_rows() {
  local -a on; on=("${(@f)$(_parked_on)}")
  local it n mark kind
  for it in $_parked_items; do
    n=${it#?:}
    mark=○; (( ${on[(Ie)$n]} )) && mark=●
    [[ $it == a:* ]] && kind=alias || kind=function
    printf '%s %-16s %-14s %s\n' $mark $n ${_parked_file[$n]} $kind
  done
}

_parked_set() { # $1 = 1 (enable) / 0 (disable), rest = names
  local want=$1 n; shift
  local -a on; on=("${(@f)$(_parked_on)}"); on=(${on:#})
  for n in "$@"; do
    if [[ -z ${_parked_file[$n]} ]]; then print -u2 "parked: no parked alias/function named '$n'"; continue; fi
    if (( want )); then
      (( ${on[(Ie)$n]} )) || on+=($n)
      print "  ● enabled  $n  (${_parked_file[$n]})"
    else
      on=(${on:#$n})
      print "  ○ disabled $n"
    fi
  done
  {
    print "# Enabled parked aliases/functions, one per line. Managed by \`parked\`."
    (( ${#on} )) && print -l -- ${(o)on}
  } > $_parked_enabled
  _parked_apply
}

_parked_browse() {
  if (( ! $+commands[fzf] )); then _parked_rows; return; fi
  local hl=cat; (( $+commands[bat] )) && hl='bat -l zsh -p --color=always'
  local sel
  sel=$(_parked_rows | fzf --multi --height=70% --reverse --border \
        --prompt='parked > ' --header='enter: toggle on/off · tab: select several' \
        --preview "zsh -fc 'source $_parked_dir/{3}; if (( \$+aliases[{2}] )); then alias -L -- {2}; else functions -- {2}; fi' | $hl") || return
  local line; local -a w turn_on turn_off
  for line in ${(f)sel}; do
    w=(${=line})
    if [[ $w[1] == ● ]]; then turn_off+=($w[2]); else turn_on+=($w[2]); fi
  done
  (( ${#turn_on} ))  && _parked_set 1 $turn_on
  (( ${#turn_off} )) && _parked_set 0 $turn_off
  return 0
}

parked() {
  case ${1:-browse} in
    browse)      _parked_browse ;;
    list|ls)     _parked_rows ;;
    enable|on)   shift; _parked_set 1 "$@" ;;
    disable|off) shift; _parked_set 0 "$@" ;;
    *)           print "usage: parked [browse | list | enable <name>… | disable <name>…]" ;;
  esac
}

_parked_apply
