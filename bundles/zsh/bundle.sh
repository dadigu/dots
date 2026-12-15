# zsh: login shell with autosuggestions, syntax highlighting, vi-mode and fzf / zoxide (`cd`) /
# starship / mise. Config lives in ~/.config/zsh (ZDOTDIR); history and caches in
# ~/.local/state/zsh and ~/.cache/zsh, outside the repo.
#   aliases/*.zsh       a small core (navigation, ls via eza, please, weather, dot, ag);
#                       other bundles add aliases/<bundle>.zsh, so their aliases exist only
#                       when that bundle is installed
#   os/<os>.zsh         per-OS env, plugin paths and completions

DESCRIPTION="zsh + plugins (autosuggestions, highlighting, vi-mode), core aliases, login shell"
OS=(arch macos)
PACKAGES_ARCH=(zsh zsh-autosuggestions zsh-syntax-highlighting zsh-completions eza fzf zoxide bat fd starship)
PACKAGES_AUR=(zsh-vi-mode)
PACKAGES_BREW=(zsh-autosuggestions zsh-syntax-highlighting zsh-completions zsh-vi-mode eza fzf zoxide bat fd starship mise)

on_install() {
  local zsh_bin; zsh_bin="$(command -v zsh)"

  # Homebrew's share dirs are group-writable, so compinit rejects them as insecure and asks on
  # every shell. Homebrew's own fix (brew info zsh-completions):
  if [[ "$DOT_OS" == macos ]] && command -v brew >/dev/null; then
    local share; share="$(brew --prefix)/share"
    chmod go-w "$share" && chmod -R go-w "$share/zsh" 2>/dev/null || true
  fi

  # Tests on machines without the plugins installed (stubbed packages) skip the startup check
  if [[ -n "${DOTS_SKIP_ZSH_CHECK:-}" ]]; then info "skipping the zsh startup check"; return 0; fi

  # Smoke test before making it the login shell: an interactive zsh must start cleanly.
  local out
  out="$(TERM=xterm-256color "$zsh_bin" -i -c 'print -r -- __zsh_ok__' 2>&1 </dev/null)" || true
  # Without a terminal (CI, `dots install </dev/null`) zsh can't enable the line editor; not an error
  out="$(grep -v "can't change option: zle" <<<"$out" || true)"
  if [[ "$out" != *__zsh_ok__* || "$(grep -v __zsh_ok__ <<<"$out")" == *[![:space:]]* ]]; then
    warn "zsh printed errors on startup; not changing login shell:"
    printf '%s\n' "$out" >&2
    return 1
  fi
  ok "interactive zsh starts cleanly"

  local current
  current="$(getent passwd "$USER" 2>/dev/null | cut -d: -f7 || dscl . -read "/Users/$USER" UserShell 2>/dev/null | awk '{print $2}')"
  if [[ "$current" == "$zsh_bin" ]]; then
    ok "login shell is already zsh"
  elif ! interactive; then
    warn "login shell is $current; make it zsh with: chsh -s $zsh_bin"
  else
    grep -qxF "$zsh_bin" /etc/shells || echo "$zsh_bin" | sudo tee -a /etc/shells >/dev/null
    step "Changing login shell to $zsh_bin (asks for your password)"
    chsh -s "$zsh_bin"
    ok "login shell is now zsh; reboot once so the whole session picks it up"
    info "(logging out is not enough: the systemd user manager keeps the old \$SHELL)"
  fi
}

on_remove() {
  warn "login shell stays zsh; switch back with: chsh -s /bin/bash"
}
