# surfingkeys: config for the Surfingkeys browser extension, linked to a stable path that
# the extension loads directly (no copy-pasting). One-time setup per browser, see on_install.

DESCRIPTION="Surfingkeys extension config, loaded from ~/.config/surfingkeys/config.js"
OS=(arch macos)

on_install() {
  info "One-time setup in each browser:"
  info "  1. Extensions page → Surfingkeys → Details → enable \"Allow access to file URLs\""
  info "  2. Surfingkeys settings → Advanced mode → \"Load settings from\":"
  info "       file://$HOME/.config/surfingkeys/config.js"
  info "     then Save. After editing the file, open the settings page and Save again to reload."
}
