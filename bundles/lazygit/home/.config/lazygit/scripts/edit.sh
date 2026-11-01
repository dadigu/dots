#!/usr/bin/env bash
# Open a file (passed by lazygit) in neovim, at the first changed line.
# lazygit suspends while nvim runs (the custom command uses `output: terminal`).
set -euo pipefail

file="$1"

# Unstaged diff first, then staged; untracked or unchanged files open at line 1.
first_changed_line() {
  local diff
  diff=$(git diff -U0 -- "$file" 2>/dev/null)
  [ -n "$diff" ] || diff=$(git diff --cached -U0 -- "$file" 2>/dev/null)
  printf '%s\n' "$diff" | grep -m1 '^@@' | sed -E 's/.*\+([0-9]+).*/\1/' || true
}
line=$(first_changed_line || true)

exec nvim "+${line:-1}" "$file"
