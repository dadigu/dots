# leader-key: launcher on a leader key (Caps Lock → Hyper from the keyboard bundle), then
# one or two letters to open an app, folder or command. b opens the default browser
# (open-default-browser from the aerospace bundle).

DESCRIPTION="Leader Key launcher (Hyper, then letters), config in ~/.config/leader-key"
OS=(macos)
DEPENDS=(keyboard aerospace)
PACKAGES_CASK=(leader-key)

on_install() {
  info "Leader Key → Settings → Config directory: set it to ~/.config/leader-key (once)"
}
