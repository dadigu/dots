# lazygit: config, custom commands (open in nvim, GitHub PRs, misc) and delta renderers.
# Colors use named ANSI colors so lazygit follows the Omarchy theme.

DESCRIPTION="lazygit config: delta diffs, open in nvim, GitHub PR commands"
OS=(arch macos)
PACKAGES_ARCH=(lazygit)
PACKAGES_BREW=(lazygit)
DEPENDS=(git nvim)   # delta + gh come from git; the `o` commands open nvim (diffview)
