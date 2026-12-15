# lazygit: delta diffs (`|` cycles plain / line numbers / side-by-side), colors from the
# terminal theme (named ANSI colors), and custom commands:
#   o   file: open in nvim at the first change · commit file: that diff in diffview.nvim
#       branch: its PR in the browser
#   O   branch: create a PR (pick base + label) · ctrl+g: PR menu (create, open, gh-dash)
#   X   fetch + prune, dry-run merge check against the selected branch
# Aliases: lg, and a bare `git` with no arguments opens lazygit.

DESCRIPTION="lazygit config: delta diffs, open in nvim, GitHub PR commands"
OS=(arch macos)
PACKAGES_ARCH=(lazygit)
PACKAGES_BREW=(lazygit)
NOFOLD=(.config/lazygit)         # lazygit can write state.yml next to config.yml
DEPENDS=(git nvim)   # delta + gh come from git; the `o` commands open nvim (diffview)
