# yazi: terminal file manager, started with `y` (aliases/yazi.zsh): q quits and cds the shell
# to yazi's directory, Q just quits. Hidden files shown, sizes in the list, directories first;
# g q goes to the dots repo, ctrl+p previews in Quick Look (macOS). No theme file: yazi's
# default theme uses the terminal's ANSI colors, so it follows the Omarchy theme.
# Installs the preview helpers (ffmpeg, 7zip, poppler, resvg, imagemagick). Only yazi.toml and
# keymap.toml are tracked; `ya pkg` writes next to them.

DESCRIPTION="yazi file manager (y): previews, q = quit + cd, theme follows the terminal"
OS=(arch macos)
# Preview helpers: video (ffmpeg), archives (7zip), PDF (poppler), SVG (resvg), images/fonts (imagemagick)
PACKAGES_ARCH=(yazi ffmpeg 7zip jq poppler resvg imagemagick wl-clipboard)
PACKAGES_BREW=(yazi ffmpeg sevenzip jq poppler resvg imagemagick)
DEPENDS=(zsh)                    # fd, ripgrep, fzf, zoxide and the y wrapper come with zsh
NOFOLD=(.config/yazi)            # `ya pkg` writes package.toml and plugins/ there
