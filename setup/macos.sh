# dots setup on macOS (sourced by `dots setup`): what a fresh Mac needs before bundles install.
# Safe to re-run; anything already present is skipped.

# Command Line Tools: git, make, compilers (Homebrew needs them too)
if xcode-select -p >/dev/null 2>&1; then
  ok "Command Line Tools installed"
else
  step "Installing the Command Line Tools (a macOS dialog opens)"
  xcode-select --install 2>/dev/null || true
  until xcode-select -p >/dev/null 2>&1; do sleep 5; done
  ok "Command Line Tools installed"
fi

# Homebrew: every bundle's macOS packages come from it
if command -v brew >/dev/null; then
  ok "Homebrew installed ($(brew --prefix))"
else
  step "Installing Homebrew (asks for your password)"
  interactive || export NONINTERACTIVE=1
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  for b in /opt/homebrew/bin/brew /usr/local/bin/brew; do [[ -x "$b" ]] && eval "$("$b" shellenv)" && break; done
  command -v brew >/dev/null || die "Homebrew didn't install"
  ok "Homebrew installed ($(brew --prefix)); the zsh bundle puts it on PATH for new shells"
fi
