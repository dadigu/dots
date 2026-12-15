# gh-dash: GitHub PR/issue dashboard (`gh dash` or `ghd`, a gh extension; also lazygit ctrl+g → l).
# Sections: needs my review, my PRs, open PRs, my / assigned / involved issues.
# Enter reviews a PR in tuicr, Shift+Enter does the same in a new herdr tab; `d` shows the
# diff in diffnav. Colors are ANSI numbers, so it follows the terminal (Omarchy) theme.

DESCRIPTION="gh-dash PR/issue dashboard (gh dash): tuicr reviews, diffnav diffs"
OS=(arch macos)
PACKAGES_ARCH=(diffnav jq)
PACKAGES_BREW=(diffnav jq)
DEPENDS=(git tuicr)              # gh comes with git; Enter opens tuicr

on_install() {
  command -v gh >/dev/null || die "gh not found (install the git bundle)"
  if gh extension list 2>/dev/null | grep -q 'dlvhdr/gh-dash'; then
    ok "gh-dash already installed (update: gh extension upgrade gh-dash)"
  else
    step "Installing gh-dash (gh extension)"
    gh extension install dlvhdr/gh-dash
  fi
  gh auth status >/dev/null 2>&1 || warn "gh is not logged in: gh auth login"
}
