# vivaldi: Vivaldi browser, with proprietary codecs on Linux. ~/.config/vivaldi-stable.conf holds
# its Linux launch flags (native Wayland, gnome-libsecret passwords), like Omarchy's
# chromium-flags.conf. Its own settings are not tracked: Vivaldi Sync (sign in once) carries
# bookmarks, passwords and settings between machines.
# The default browser is never set here: use the browser's own "make default" button.

DESCRIPTION="Vivaldi browser (native Wayland flags on Linux)"
OS=(arch macos)
PACKAGES_ARCH=(vivaldi vivaldi-ffmpeg-codecs)
PACKAGES_CASK=(vivaldi)

on_install() {
  info "sign in to Vivaldi Sync (Settings → Sync) to bring your settings over"
}
