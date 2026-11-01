# bat: theme follows the terminal (ANSI colors) on every OS. On Omarchy this matches what
# BAT_THEME=ansi already does; on macOS it replaces a per-theme .tmTheme file.
# delta, fzf previews, superfile previews and man pages (Omarchy's MANPAGER) use bat's theme.

DESCRIPTION="bat config: ANSI theme, follows the terminal colors"
OS=(arch macos)
PACKAGES_ARCH=(bat)
PACKAGES_BREW=(bat)
