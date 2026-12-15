# macOS

# Add the SSH key to the agent, passphrase from the macOS keychain
alias ssh-fix="ssh-add --apple-use-keychain ~/.ssh/id_ed25519"

# Quick Look preview: ql <file>...  (several files: arrows step through, grid button shows all)
# qlmanage never takes focus on its own, so activate it (pid-based: works under any WM),
# then Esc closes it. Blocks until the preview closes.
ql() {
  (( $# )) || { echo "usage: ql <file>..." >&2; return 1 }
  setopt local_options no_monitor no_notify
  qlmanage -p "$@" >/dev/null 2>&1 &
  local pid=$!
  osascript -l JavaScript -e "
    ObjC.import('AppKit');
    for (let i = 0; i < 40; i++) {
      const app = \$.NSRunningApplication.runningApplicationWithProcessIdentifier($pid);
      if (app && !app.isNil()) {
        app.activateWithOptions(3);
        if (\$.NSWorkspace.sharedWorkspace.frontmostApplication.processIdentifier == $pid) break;
      }
      delay(0.05);
    }" >/dev/null 2>&1
  wait $pid
}
