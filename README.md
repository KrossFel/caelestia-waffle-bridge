# Caelestia Waffle Bridge

A small bridge that lets you switch between Caelestia Shell and the Waffle interface from the same Hyprland session.

## Features

- Switch between Caelestia and Waffle
- Keep only one shell running at a time
- Super opens the Waffle Start Menu in Waffle mode
- Caelestia restores its normal Super binding
- Waffle mode survives a Hyprland reload
- Automatic fallback to Caelestia if Waffle fails to start
- Backup before installation and removal

## Requirements

- Arch Linux
- Hyprland
- Caelestia Shell
- Quickshell
- Bash
- Python 3
- The included Waffle files

## Installation

Clone or download the repository, then run:

```bash
./install.sh
```

The installer installs the adapted Waffle interface, the bridge script, and the Hyprland integration.

## Usage

Switch to Waffle:

```bash
caelestia-waffle-mode waffle
```

Switch to Caelestia:

```bash
caelestia-waffle-mode caelestia
```

Toggle between modes:

```bash
caelestia-waffle-mode toggle
```

Show the current mode:

```bash
caelestia-waffle-mode status
```

Run a configuration check:

```bash
caelestia-waffle-mode check
```

Open the Waffle Start Menu:

```bash
caelestia-waffle-mode start-menu
```

Restore the Caelestia configuration:

```bash
caelestia-waffle-mode restore
```

## Hotkeys

- `Super` — open the Waffle Start Menu in Waffle mode
- `Ctrl+Escape` — open the Waffle Start Menu
- `Ctrl+Super+W` — switch between Caelestia and Waffle

## Uninstall

Run:

```bash
./uninstall.sh
```

The uninstaller removes the adapted Waffle configuration, the bridge script, and the Bridge section from `hypr-user.lua`.

A backup is created before removal.

## Notes

This project is intended for setups using the Caelestia Shell Hyprland configuration with `~/.config/caelestia/hypr-user.lua`.

The Waffle interface included in this repository is adapted from the Waffle interface in `end-4/dots-hyprland`.

See `THIRD-PARTY-NOTICES.md` for attribution and third-party licensing information.
