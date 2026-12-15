# keyboard: system-wide key remapping, same layer on both OSes.
#
# Linux (keyd, system.arch/etc/keyd/default.conf):
#   • Caps Lock → Escape
#   • Hold Space → nav layer: h/j/k/l = arrows, d/u = PageDown/PageUp (tap = space; a space
#     typed mid-word is always a space)
#   • Omarchy's Compose key moves from Caps Lock to Right Alt
#   Edit default.conf, then: sudo keyd reload
#   Panic escape if the keyboard misbehaves: Backspace + Escape + Enter
#
# macOS (Karabiner-Elements, karabiner/ is a karabiner.ts project):
#   • Caps Lock → Hyper (Escape when tapped), used by Leader Key
#   • Hold Space → the same nav layer
#   Edit karabiner/src/*.ts, then: dots install keyboard (or `npm run build` in karabiner/).
#   The build writes ~/.config/karabiner/karabiner.json (Karabiner's own file, not tracked).
#   • US-Icelandic layout (keylayout/): US ISO where Option types á é í ó ú ý ð æ þ ö directly.
#     Edit keylayout/generate.py, then: dots install keyboard. macOS ignores symlinked layouts,
#     so it's copied to ~/Library/Keyboard Layouts/; a new layout shows up after a re-login.

DESCRIPTION="Caps→Esc, hold-Space nav layer (keyd on Linux, Karabiner on macOS)"
OS=(arch macos)
PACKAGES_ARCH=(keyd)
PACKAGES_CASK=(karabiner-elements)

on_install() {
  case "$DOT_OS" in
    arch)  keyd_setup ;;
    macos) keylayout_install; karabiner_build ;;
  esac
}

on_remove() {
  # Links are removed after this hook; keyd keeps running but with no config
  # (all keys pass through untouched). Stop it entirely:
  [[ "$DOT_OS" == arch ]] && { sudo systemctl disable --now keyd || true; }
  [[ "$DOT_OS" == macos ]] && info "Karabiner-Elements stays installed; its rules stay in karabiner.json"
  return 0
}

keyd_setup() {
  # restart (not `keyd reload`): works whether or not keyd was already running,
  # and doesn't race the control socket right after first start.
  sudo systemctl enable keyd
  sudo systemctl restart keyd
  systemctl is-active --quiet keyd || die "keyd failed to start (see: journalctl -u keyd)"
  ok "keyd running with $(readlink -f /etc/keyd/default.conf)"

  hypr_reload || true
}

keylayout_install() {
  local dest="$HOME/Library/Keyboard Layouts"
  python3 "$BUNDLE_DIR/keylayout/generate.py"
  mkdir -p "$dest"
  rm -f "$dest/US-Icelandic.keylayout"
  cp "$BUNDLE_DIR/keylayout/US-Icelandic.keylayout" "$dest/"
  ok "US-Icelandic layout installed (pick it in System Settings → Keyboard → Input Sources)"
}

karabiner_build() {
  # karabiner.ts edits the "Default profile" in karabiner.json, which Karabiner creates on first launch
  if [[ ! -f "$HOME/.config/karabiner/karabiner.json" ]]; then
    open -a "Karabiner-Elements" 2>/dev/null || true
    warn "Open Karabiner-Elements once and allow its permissions (driver, Input Monitoring),"
    warn "then run: dots install keyboard"
    return 0
  fi

  # node: whatever is on PATH, else mise (installs on demand), else Homebrew
  local run=()
  if ! command -v npm >/dev/null; then
    if command -v mise >/dev/null; then run=(mise exec node@lts --)
    else step "Installing node (brew)"; brew install node; fi
  fi

  step "Building Karabiner rules (karabiner.ts)"
  (cd "$BUNDLE_DIR/karabiner" && "${run[@]}" npm ci --silent && "${run[@]}" npm run --silent build)
  ok "karabiner.json updated (Default profile)"
}
