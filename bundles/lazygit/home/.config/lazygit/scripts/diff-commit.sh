#!/usr/bin/env bash
# Open a commit's change to one file in diffview.nvim (parent vs. this commit, `<hash>^!`).
# lazygit suspends while nvim runs (`output: terminal`). Quit with :qa.
set -euo pipefail

commit="$1"
file="$2"

exec nvim -c "DiffviewOpen ${commit}^! -- ${file}"
