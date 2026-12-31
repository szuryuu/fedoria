# Fedoria

Personal Fedora desktop configuration centered on BSPWM. This repository keeps portable `~/.config` settings, themes, and scripts under version control while leaving application state and credentials out.

---

## Configuration Highlights

- **BSPWM desktop** — BSPWM, SXHKD bindings, Picom, Polybar, Eww widgets, and 18 rice themes with their assets.
- **Desktop experience** — Dunst notifications, Kitty, GTK, Qt6ct, Cava, MPD, and Spicetify settings.
- **Development tools** — Neovim, Zed, Fastfetch, Clipcat, and Matugen configuration.

## Architecture Overview

### 1. Window Management

- **BSPWM**: window-manager rules, startup services, keybindings, themes, and helper scripts.
- **Polybar / Eww / Picom**: managed from the BSPWM configuration and selected rice.
- **Dunst**: notification styling and behavior.

### 2. Theming and Applications

- **Rices**: complete BSPWM themes, wallpapers, and Polybar layouts.
- **Kitty, GTK, Qt6ct, Matugen**: terminal and application appearance.
- **Cava, MPD, Spicetify**: media-player and visualizer settings.

### 3. Development Workflow

- **Neovim and Zed**: editor configuration.
- **Fastfetch and Clipcat**: terminal information and clipboard tooling.

## Synchronization

Run the sync script from the repository root to copy the tracked configuration from `~/.config` into this repository:

```bash
./sync-file.sh
```

The script excludes MPD runtime files (`socket`, log, database, and state), redacts credential-valued fields in the repository copies of Zed JSON and the BSPWM Weather script, then scans the repository. It does not edit files under `~/.config`.

## Secret scanning

Run `./check-secrets.sh` to scan tracked and untracked repository files, or `./check-secrets.sh --staged` to scan staged content. Findings report only file paths and line numbers. The pre-commit hook runs the staged scan; enable it in this clone and every new clone with:

```bash
git config core.hooksPath .githooks
```

## Niri sleep lock

The Niri user service launches `sleep-lock`, which uses Glyph's lock UI and keeps swaylock as a fallback. Install and start it from the repository root:

```bash
install -Dm644 niri/systemd/niri-sleep-lock.service ~/.config/systemd/user/niri-sleep-lock.service
systemctl --user daemon-reload
systemctl --user add-wants niri.service niri-sleep-lock.service
systemctl --user start niri-sleep-lock.service
```

The Niri sync rule protects both `niri/rescue` and `niri/systemd/` from `rsync --delete`.

## Project Structure

```text
.
├── bspwm/        # BSPWM, themes, scripts, Polybar, Picom, and Eww
├── kitty/        # Terminal configuration and themes
├── dunst/        # Notification daemon settings
├── nvim/         # Neovim configuration
├── zed/          # Zed settings (API key redacted)
├── matugen/      # Dynamic theme templates
├── cava/         # Audio visualizer configuration
├── spicetify/    # Spotify theme and marketplace settings
└── sync-file.sh  # Sync ~/.config into this repository
```

## License

This project is licensed under the [MIT License](LICENSE).
