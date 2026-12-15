# vivaldi: Vivaldi as the default browser, with proprietary codecs. On Linux,
# ~/.config/vivaldi-stable.conf holds launch flags (native Wayland, gnome-libsecret passwords),
# like Omarchy's chromium-flags.conf. Its own settings are not tracked: Vivaldi Sync (sign in
# once) carries bookmarks, passwords and settings between machines.
# Omarchy's web apps (Super+Shift+…) open in the default browser, Vivaldi included.

DESCRIPTION="Vivaldi as default browser (native Wayland, proprietary codecs)"
OS=(arch macos)
PACKAGES_ARCH=(vivaldi vivaldi-ffmpeg-codecs)
PACKAGES_CASK=(vivaldi)

on_install() {
  [[ "$DOT_OS" == arch ]] || { info "set Vivaldi as default browser in System Settings → Desktop & Dock"; return 0; }
  # What `omarchy default browser` does, for a browser it doesn't list. Links go through
  # omarchy-browser.desktop, which opens them in this default.
  env -u BROWSER XDG_CURRENT_DESKTOP= xdg-settings set default-web-browser vivaldi-stable.desktop
  ok "default browser: $(omarchy-cmd-default-browser 2>/dev/null || xdg-settings get default-web-browser)"
  info "sign in to Vivaldi Sync (Settings → Sync) to bring your settings over"
}

on_remove() {
  [[ "$DOT_OS" == arch ]] && command -v omarchy >/dev/null && omarchy default browser chromium || true
}
