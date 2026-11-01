# macOS specifics. Sourced first by .zshrc. (Not yet tested on the Mac.)

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

_zsh_plugin_dirs=($HOMEBREW_PREFIX/share $HOMEBREW_PREFIX/opt/zsh-vi-mode/share)
fpath=($HOMEBREW_PREFIX/share/zsh-completions $HOMEBREW_PREFIX/share/zsh/site-functions $fpath)
