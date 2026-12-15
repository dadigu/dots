# raycast: launcher, plus script commands (Docker status, open Applications/Downloads,
# Chrome with remote debugging for the chrome-devtools MCP). Raycast's own settings sync
# through its account, so only the script commands are here.

DESCRIPTION="Raycast + script commands"
OS=(macos)
PACKAGES_CASK=(raycast)

on_install() {
  info "Raycast → Settings → Extensions → Script Commands → Add Directories:"
  info "  ~/.config/raycast/script-commands (once)"
}
