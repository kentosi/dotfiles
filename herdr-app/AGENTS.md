# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository.

## What this is

Config for the **Herdr desktop app** (`/Applications/Herdr.app`, bundle id `dev.herdr.app`). This is separate from the `herdr` CLI/TUI in [`../herdr/`](../herdr/AGENTS.md): the app does not read `config.toml`, and the CLI does not read these files.

- `settings.json`: appearance, zoom, sounds, fonts, terminal metrics, worktree directory. Also written by the app's settings UI (Cmd+,).
- `keys.json`: every keybinding, in sections `global`, `terminal`, `layout:<name>`, `mod:<name>`.

Both are symlinked live from `~/.config/herdr-app/`, and the app applies edits immediately. If a file is invalid, the app keeps the last good version and writes the reason to `~/.config/herdr-app/settings.error` / `keys.error`. Check for those after an edit.

## Gotchas

- **`keys.json` stops getting new defaults once edited.** An untouched keys file is refreshed with new shortcuts on upgrade; any edit (even whitespace) makes the whole file yours, so new default shortcuts must be added by hand afterwards.
- **Everything else in `~/.config/herdr-app/` is deliberately not tracked.** Layouts, mods, themes, icons and `frame/` are shipped by Herdr and replaced on every start. `view.json`, `shared.json`, `window.json`, `data/`, `telemetry/` etc. are runtime state. To customize a shipped layout or mod, clone it (`herdr-app do layout.clone '{"name":"main","as":"my-layout"}'`), then add the clone here.
- **The full reference is `~/.config/herdr-app/AGENTS.md`**, which the app rewrites on every start to match the installed version. Read it before making non-trivial changes.
- If the app ever saves a file by replacing it instead of writing through the symlink, the link is lost. Check with `ls -l ~/.config/herdr-app/{settings,keys}.json` if changes stop syncing.
