# herdr: terminal workspace manager config + plugins. Prefix ctrl+space, herdr's default keys
# plus a few overrides; prefix+? lists every binding. Theme "terminal", so it follows the
# terminal / Omarchy colors.
#   plugins: herdr-splits (ctrl+h/j/k/l across herdr panes and nvim splits), sessionizer
#   (prefix+f, needs bun), reviewr (prefix+i), plugin manager (prefix+p)
#   popups: prefix+. dots repo in nvim, prefix+enter scratch shell, prefix+d gh-dash
# config.toml, sounds/ and plugin settings (plugins/config/) are linked; the plugins themselves
# install into ~/.config/herdr/plugins (not tracked).
# After editing config.toml: herdr config check && herdr server reload-config

DESCRIPTION="herdr config (theme follows terminal) + herdr-splits, sessionizer, reviewr, plugin manager"
OS=(arch macos)
PACKAGES_ARCH=(herdr)
PACKAGES_BREW=(herdr)
NOFOLD=(.config/herdr/plugins/config/sessionizer)   # with its parents: plugins install next to config.toml
DEPENDS=(nvim)   # ctrl+h/j/k/l navigation pairs with herdr-splits.nvim in the nvim bundle

# owner/repo[|min herdr for latest|ref to use on older herdr]
HERDR_PLUGINS=(
  "lmilojevicc/herdr-splits.nvim"             # ctrl+h/j/k/l across herdr panes and nvim splits
  "andrewchng/herdr-sessionizer"              # prefix+f / prefix+shift+f: open project / worktree workspace (needs bun)
  "persiyanov/herdr-reviewr|0.9.3|v0.45.0"    # prefix+i: review the agent's diff in a side pane
  "speardragon/herdr-plugin-manager"          # prefix+p: list plugins, update them (needs python3)
)

version_lt() { [[ "$1" != "$2" && "$(printf '%s\n%s\n' "$1" "$2" | sort -V | head -1)" == "$1" ]]; }

on_install() {
  command -v herdr >/dev/null || die "herdr not found"

  # sessionizer runs on bun
  if ! command -v bun >/dev/null; then
    if command -v mise >/dev/null; then
      step "Installing bun (mise)"; mise_install bun@latest
    elif command -v brew >/dev/null; then
      step "Installing bun (brew)"; brew install oven-sh/bun/bun
    else
      warn "bun not found; sessionizer won't run until it's installed"
    fi
  fi

  local installed entry repo min ref key herdr_version args
  herdr_version="$(herdr --version | awk '{print $2}')"
  installed="$(herdr plugin list 2>/dev/null || true)"
  for entry in "${HERDR_PLUGINS[@]}"; do
    IFS='|' read -r repo min ref <<<"$entry"
    key="${repo#*/}"; key="${key#herdr-}"; key="${key%.nvim}"   # e.g. splits, sessionizer, reviewr
    if grep -qiF "$key" <<<"$installed"; then
      ok "plugin ${repo#*/} already installed"
      continue
    fi
    args=("$repo" --yes)   # the plugins are chosen here; don't ask (and there's no prompt in CI)
    if [[ -n "$min" ]] && version_lt "$herdr_version" "$min"; then
      warn "${repo#*/} latest needs herdr $min (have $herdr_version); installing $ref"
      args+=(--ref "$ref")
    fi
    step "Installing herdr plugin ${args[*]}"
    herdr plugin install "${args[@]}"
  done

  herdr config check
  herdr server reload-config >/dev/null 2>&1 && ok "reloaded running herdr" || true
}
