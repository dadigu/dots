# vicinae: Raycast-like launcher on Super+Space; the Omarchy menu moves to Super+Alt+Space.
# Runs as the systemd user service shipped with the package (Omarchy's session uses uwsm,
# which exports the session environment to systemd, so launched apps get the right env).

DESCRIPTION="Vicinae launcher on Super+Space, Omarchy menu on Super+Alt+Space"
OS=(arch)
PACKAGES_AUR=(vicinae-bin)

on_install() {
  systemctl --user daemon-reload
  systemctl --user enable --now vicinae.service
  systemctl --user is-active --quiet vicinae.service || die "vicinae.service failed to start (journalctl --user -u vicinae)"
  ok "vicinae server running"

  hypr_reload
}

on_remove() {
  systemctl --user disable --now vicinae.service 2>/dev/null || true
  info "drop-in removed; Omarchy's Super+Space menu is back after: hyprctl reload"
}
