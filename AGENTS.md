# AGENTS.md

This file provides guidance to AI coding agents when working with code in this repository.

## What this is

A personal dotfiles repo: one folder per tool, each holding that tool's config file(s) more or less as the tool expects to find them (e.g. `tmux/tmux.conf`, `wezterm/wezterm.lua`). There's no build, lint, or test pipeline, and no `install.sh`/stow setup wiring these into `$HOME` — most of these files are plain backups, not symlinked from their real config location, so a change only takes effect once it's copied (or manually symlinked) to where the tool actually reads from. There are seven exceptions, all symlinked live: `claude/CLAUDE.md` from `~/.claude/CLAUDE.md` (see [`claude/AGENTS.md`](claude/AGENTS.md)), the whole `nvim/` folder from `~/.config/nvim` (see [`nvim/AGENTS.md`](nvim/AGENTS.md)), `ghostty/config` from `~/.config/ghostty/config`, `aerospace/aerospace.toml` from `~/.config/aerospace/aerospace.toml`, the whole `flashspace/` folder from `~/.config/flashspace`, `herdr/config.toml` + `herdr/.plugins.lock` from `~/.config/herdr/`, and `herdr-app/settings.json` + `herdr-app/keys.json` from `~/.config/herdr-app/`. Validate a change by reloading it in the tool itself, not by running anything in this repo.

## Folders

Folders with real depth to explain carry their own `AGENTS.md` — read that file before editing inside them. Everything else is a single, largely self-explanatory config file, noted inline below.

| Folder | Contents | Details |
| --- | --- | --- |
| `nvim/` | Neovim config (Lua, `lazy.nvim`) | [`nvim/AGENTS.md`](nvim/AGENTS.md) |
| `nvim-linode/` | Lightweight Neovim config for the remote Linode server: same layout as `nvim/` but only options, keymaps (plus OSC 52 clipboard over SSH) and three plugins (vim-sneak, gruvbox-material, lualine). Not used on this Mac; on the server, symlink it to `~/.config/nvim` | follows [`nvim/AGENTS.md`](nvim/AGENTS.md) |
| `wezterm/` | WezTerm terminal config (Lua) | [`wezterm/AGENTS.md`](wezterm/AGENTS.md) |
| `herdr/` | `herdr` CLI/TUI config; `config.toml` and `.plugins.lock` symlinked live from `~/.config/herdr/` | [`herdr/AGENTS.md`](herdr/AGENTS.md) |
| `herdr-app/` | Herdr desktop app config (separate from the CLI's); `settings.json` and `keys.json` symlinked live from `~/.config/herdr-app/` | [`herdr-app/AGENTS.md`](herdr-app/AGENTS.md) |
| `claude/` | Canonical, git-tracked copy of the user's *global* Claude Code instructions (`claude/CLAUDE.md`), symlinked live from `~/.claude/CLAUDE.md` | [`claude/AGENTS.md`](claude/AGENTS.md) |
| `aerospace/` | `aerospace/aerospace.toml` — AeroSpace tiling window manager; starts as the bundled default config; symlinked live from `~/.config/aerospace/aerospace.toml` (reload with `aerospace reload-config` or alt+shift+; then esc) | — |
| `flashspace/` | FlashSpace (virtual workspace manager) — `settings.json` and `profiles.json` (workspaces, per-workspace apps and shortcuts); whole folder symlinked live from `~/.config/flashspace`. FlashSpace rewrites these from its settings UI, so quit it before hand-editing or it may overwrite the change | — |
| `alacritty/` | `alacritty.yml` — colorscheme only | — |
| `ghostty/` | `ghostty/config` — font, theme; symlinked live from `~/.config/ghostty/config` (reload in Ghostty with Cmd+Shift+,) | — |
| `glow/` | JSON style themes for `glow` (terminal Markdown renderer) | — |
| `kitty/` | `kitty/kitty.conf` — mirrors the ghostty look (Gruvbox Dark, Hack Nerd Font, translucent bg) | — |
| `tmux/` | `tmux/tmux.conf` | — |
| `vimwiki/` | Personal notes/journal in Markdown (vimwiki). Content, not configuration — don't edit unless asked to. | — |

Loose files at the repo root aren't tool folders: `.ideavimrc` (IdeaVim config for JetBrains IDEs), `karabiner-gav.json` (Karabiner-Elements keyboard remapping), `intellij-settings.zip` (exported IntelliJ settings archive, binary).
