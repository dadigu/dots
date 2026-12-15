# macos: system preferences via `defaults write` (defaults.sh): fast key repeat, no natural
# scrolling, tap to click, Finder list view with hidden files and extensions, a tiny auto-hiding
# Dock, PNG screenshots without shadows.
# Settings that only make sense with AeroSpace live in the aerospace bundle.
# Safe to re-run: every setting is idempotent, except wiping the Dock's app icons, which only
# happens on the first install. Some changes need a logout to take effect.
# Aliases: ql <file>… (Quick Look), ssh-fix (add the SSH key with the keychain passphrase).

DESCRIPTION="macOS preferences: fast key repeat, Finder, Dock, screenshots, trackpad"
OS=(macos)

on_install() {
  step "Applying macOS defaults"
  bash "$BUNDLE_DIR/defaults.sh"

  local marker="$STATE_DIR/macos-dock-wiped"
  if [[ ! -f "$marker" ]]; then
    defaults write com.apple.dock persistent-apps -array
    defaults write com.apple.dock persistent-others -array
    mkdir -p "$STATE_DIR" && touch "$marker"
    ok "cleared the Dock's app icons (first install only)"
  fi

  killall Finder Dock SystemUIServer 2>/dev/null || true
  ok "done; some settings need a logout to take effect"
}
