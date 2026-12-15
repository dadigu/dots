# leader-key: launcher on a leader key (Caps Lock → Hyper from the keyboard bundle), then
# one or two letters to open an app, folder or command. b opens the default browser
# (open-default-browser from the aerospace bundle).

DESCRIPTION="Leader Key launcher (Hyper, then letters), config in ~/.config/leader-key"
OS=(macos)
DEPENDS=(keyboard aerospace)
PACKAGES_CASK=(leader-key)

on_install() {
  local domain=com.brnbw.Leader-Key dir="$HOME/.config/leader-key"
  if [[ "$(defaults read "$domain" configDir 2>/dev/null)" == "$dir" ]]; then
    ok "Leader Key already reads ~/.config/leader-key"
    return 0
  fi
  local running=0
  pgrep -x "Leader Key" >/dev/null && running=1
  ((running)) && osascript -e 'quit app "Leader Key"'
  defaults write "$domain" configDir "$dir"
  ((running)) && open -a "Leader Key"
  ok "Leader Key now reads ~/.config/leader-key"
}
