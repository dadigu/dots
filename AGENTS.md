# AGENTS.md

Dotfiles for macOS and Linux (Omarchy / Arch first), installed one opt-in bundle at a time by
the `dots` command. Read [GLOSSARY.md](GLOSSARY.md) for the terms used here.

## Map

| Path | What it is |
|---|---|
| `dots` | The CLI (bash 3.2): setup, list, install, link, remove, status |
| `bundles/<name>/bundle.sh` | One bundle: packages, OS, dependencies, hooks. Its opening comment is the bundle's docs |
| `bundles/<name>/home*/`, `system*/` | Config files, linked into `$HOME` / `/` (per OS: `.macos`, `.arch`) |
| `profiles/<name>` | Lists of bundles for `dots install @<name>` (`mac`, `omarchy`) |
| `setup/<os>.sh` | `dots setup`: what a fresh machine needs before any bundle |
| `tools/render-theme` | Renders an Omarchy themed template into a bundle's macOS fallback |
| `tools/bundle-table` | Regenerates the README bundle table |
| `tests/run` | All checks, including simulated macOS and Arch installs |
| `docs/writing-a-bundle.md` | Bundle format, hooks, linking, theming, tests |
| `docs/adr/` | Design decisions and why |

## Rules

- No personal data or secrets: no names, emails, usernames, API keys, employer names, or
  absolute home paths. Use `~` / `$HOME`. Keys go in `.env` (gitignored).
- An app that exists on both macOS and Linux gets both sides in its bundle. Only
  Omarchy-specific bundles may assume Omarchy (`is_omarchy`).
- Colors follow the terminal (ANSI names, `terminal`/`ansi` themes) or an Omarchy themed
  template; never hard-code a palette in a shared config. See [ADR 0002](docs/adr/0002-colors-follow-the-terminal.md).
- `dots` and every hook run on bash 3.2. See [ADR 0003](docs/adr/0003-bash-3-2.md).
- If an app writes its own files next to its config, list the folder in `NOFOLD`, or they land in
  the repo.
- Hooks must be safe to re-run.
- Shell aliases live in the bundle of the tool they're for (`home/.config/zsh/aliases/<bundle>.zsh`),
  never in the zsh bundle, which keeps only a small core.
- Only add what the user already uses. Don't invent aliases, apps or settings.
- Comments say what the code does, not the history of why it changed.
- After adding a bundle or changing a `DESCRIPTION`, run `tools/bundle-table`.
- Commits use conventional commits: `type(bundle): summary`.

## Check your work

```bash
tests/run              # bash 4+, zsh, Python 3.11+, Lua 5.4, npm
```

macOS ships bash 3.2, so on a Mac run the tests in a container (the command is in
[docs/writing-a-bundle.md](docs/writing-a-bundle.md#tests)). Don't run `dots install` on the
user's machine to test a change unless asked: it changes their live config.
