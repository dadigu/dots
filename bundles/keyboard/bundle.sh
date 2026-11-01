# keyboard: system-wide key remapping via keyd
#   • Caps Lock → Escape
#   • Hold Space → nav layer: h/j/k/l = arrows, d/u = PageDown/PageUp
#   • Omarchy's Compose key moves from Caps Lock to Right Alt
#
# Edit system/etc/keyd/default.conf, then: sudo keyd reload
# Panic escape if the keyboard misbehaves: Backspace + Escape + Enter

DESCRIPTION="keyd: Caps→Esc, hold-Space nav layer (hjkl arrows, d/u page)"
OS=(arch)
PACKAGES_ARCH=(keyd)

on_install() {
  # restart (not `keyd reload`): works whether or not keyd was already running,
  # and doesn't race the control socket right after first start.
  sudo systemctl enable keyd
  sudo systemctl restart keyd
  systemctl is-active --quiet keyd || die "keyd failed to start (see: journalctl -u keyd)"
  ok "keyd running with $(readlink -f /etc/keyd/default.conf)"

  if is_omarchy; then
    ensure_hypr_dropins
    hypr_reload || true
  fi
}

on_remove() {
  # Links are removed after this hook; keyd keeps running but with no config
  # (all keys pass through untouched). Stop it entirely:
  sudo systemctl disable --now keyd || true
}
