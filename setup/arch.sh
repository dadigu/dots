# dots setup on Arch (sourced by `dots setup`). Nothing is needed yet: Omarchy ships git, mise
# and gh, and bundles install their own packages. Machine prep that bundles depend on goes here.

if is_omarchy; then
  ok "Omarchy $(omarchy version 2>/dev/null || true)"
else
  ok "Arch Linux (packages via pacman; AUR bundles need yay or paru)"
fi
