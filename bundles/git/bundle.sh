# git: global git config, delta pager, per-folder identities, GitHub CLI.
#
# Identities (name/email) are never stored in this repo. `git-identity` writes them to
# ~/.config/git/identity (+ identities/), which the tracked config includes via includeIf:
#   git-identity                   list identities
#   git-identity setup             wizard: a default identity + any number of folders
#   git-identity add ~/Work/acme   every repo under ~/Work/acme/ uses this identity
#   git-identity which             identity in effect here
# GitHub HTTPS auth goes through `gh` (gh auth login).
# Aliases: gs (status), gd (diff), gaa (add all), gc (commit -m), gp (pull), glog (graph),
# gb (branch), gl (log --oneline).

DESCRIPTION="git config, delta pager, per-folder identities (git-identity), GitHub CLI"
OS=(arch macos)
PACKAGES_ARCH=(git git-delta)        # gh comes from mise on Omarchy
PACKAGES_BREW=(git git-delta gh)
NOFOLD=(.config/git)             # git-identity writes identities/ and identity here (never tracked)

on_install() {
  # GitHub CLI
  if ! command -v gh >/dev/null; then
    if command -v mise >/dev/null; then mise_install gh@latest
    else warn "gh not found; install it to use GitHub features"; fi
  fi

  # Identity: run the wizard on first install, pre-filled from any config we replaced
  if [[ ! -f "$HOME/.config/git/identity" ]] && ! interactive; then
    warn "no git identity yet; run: git-identity setup"
  elif [[ ! -f "$HOME/.config/git/identity" ]]; then
    local old="$BACKUP_DIR/$RUN_ID$HOME/.config/git/config"
    local name="" email=""
    if [[ -f "$old" ]]; then
      name="$(git config -f "$old" user.name || true)"
      email="$(git config -f "$old" user.email || true)"
    fi
    GIT_IDENTITY_DEFAULT_NAME="$name" GIT_IDENTITY_DEFAULT_EMAIL="$email" \
      "$HOME/.local/bin/git-identity" setup
  else
    ok "git identities already configured (git-identity list)"
  fi

  # GitHub login
  if command -v gh >/dev/null; then
    if gh auth status >/dev/null 2>&1; then
      ok "gh already logged in"
    elif ! interactive; then
      warn "gh is not logged in; run: gh auth login --git-protocol https"
    else
      local ans; read -rp "    Log in to GitHub with gh now? [Y/n] " ans
      if [[ "${ans:-Y}" =~ ^[Yy]$ ]]; then gh auth login --git-protocol https; fi
    fi
    # The tracked config already routes GitHub HTTPS auth through gh.
    # Don't run `gh auth setup-git`: it writes a version-pinned path into the tracked config.
  fi
  return 0
}
