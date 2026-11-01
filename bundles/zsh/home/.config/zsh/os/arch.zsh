# Arch / Omarchy specifics. Sourced first by .zshrc.

_zsh_plugin_dirs=(/usr/share/zsh/plugins)

if [[ -n ${OMARCHY_PATH:-} && -d $OMARCHY_PATH ]]; then
  # Omarchy's shell env (BROWSER, BAT_THEME=ansi so bat/delta follow the theme,
  # MANPAGER, LANG). EDITOR is already set in .zshenv, so it's kept.
  emulate sh -c '. "$OMARCHY_PATH/default/bash/envs"'

  # `omarchy` command completion: reuse Omarchy's bash completion via bashcompinit
  # (`complete -I` is bash-only, so that line is skipped).
  _os_after_compinit() {
    autoload -Uz bashcompinit && bashcompinit
    source <(grep -v '^complete -I' "$OMARCHY_PATH/default/bash/completions")
  }

  # Lazy-load `try` (Omarchy's scratch-project tool) on first use
  if (( $+commands[try] )); then
    try() { unfunction try; eval "$(command try init ~/Work/tries)"; try "$@" }
  fi
fi

# macOS muscle memory: open files/URLs with the default app
open() { xdg-open "$@" >/dev/null 2>&1 &! }
