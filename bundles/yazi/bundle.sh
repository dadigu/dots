# yazi: terminal file manager. No theme file: yazi's default theme uses the terminal's
# ANSI colors, so it follows the Omarchy theme.
# `y` wrapper (aliases/yazi.zsh): q quits and cds the shell to yazi's directory, Q just quits.

DESCRIPTION="yazi file manager (y): previews, q = quit + cd, theme follows the terminal"
OS=(arch macos)
# Preview helpers: video (ffmpeg), archives (7zip), PDF (poppler), SVG (resvg), images/fonts (imagemagick)
PACKAGES_ARCH=(yazi ffmpeg 7zip jq poppler resvg imagemagick wl-clipboard)
PACKAGES_BREW=(yazi ffmpeg sevenzip jq poppler resvg imagemagick)
DEPENDS=(zsh)                    # fd, ripgrep, fzf, zoxide and the y wrapper come with zsh
NOFOLD=(.config/yazi)            # `ya pkg` writes package.toml and plugins/ there
