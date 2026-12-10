# VYRN Shell

A modular desktop shell for **i3**, **Sway/SwayFX**, and **Hyprland**, built with [Fabric](https://github.com/Fabric-Development/fabric).

VYRN brings a cohesive desktop experience to lightweight window managers: a top bar, dock, dashboard, application launcher, notifications, media controls, clipboard history, wallpaper tools, quick settings, and a configurable settings application.

> **Development demo:** VYRN Shell is being developed as a rebranded and extended desktop-shell project. Interfaces, integrations, and packaging are still evolving.

## Supported window managers

- **i3** (X11)
- **Sway / SwayFX** (Wayland)
- **Hyprland** (Wayland; version 0.55+ with a `hyprland.lua` configuration)

For i3, rounded corners, transparency, and compositor effects require **picom v12 or newer**.

## Requirements

- Linux
- Python 3.10+
- An i3, Sway/SwayFX, or supported Hyprland session
- The installer will check and offer to install the required system dependencies.

## Install

The installer supports Arch-based and Ubuntu/Debian-based distributions.

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/floppylib/VYRN-SHELL-DEMO/rebrand/vyrn/installer/install.sh)
```

To inspect the installer first:

```bash
curl -fsSLO https://raw.githubusercontent.com/floppylib/VYRN-SHELL-DEMO/rebrand/vyrn/installer/install.sh
less install.sh
bash install.sh
```

Or clone the repository:

```bash
git clone --branch rebrand/vyrn https://github.com/floppylib/VYRN-SHELL-DEMO.git ~/.local/share/vyrn-shell
~/.local/share/vyrn-shell/installer/install.sh
```

### Installer options

| Option | Description |
| --- | --- |
| `--wm i3\|sway\|hyprland\|all` | Set up a specific window manager. |
| `--dry-run` | Show the installation plan without making changes. |
| `-y`, `--yes` | Accept prompts and prerequisite installation. |
| `-v`, `--verbose` | Show command output. |

## Launch and commands

Start the shell with:

```bash
vyrn-shell
```

Useful commands:

| Command | Description |
| --- | --- |
| `vyrn-shell` | Start VYRN Shell. |
| `vyrn-shell stop\|restart\|status` | Control or inspect the running shell. |
| `vyrn-shell settings` | Open VYRN Settings. |
| `vyrn-shell lock` | Lock the screen. |
| `vyrn-shell setup sync --wm i3\|sway\|hyprland` | Synchronize a window-manager configuration. |
| `vyrn-shell setup doctor` | Check dependencies and setup. |
| `vyrn-shell setup update` | Update the installation. |
| `vyrn-shell setup uninstall` | Uninstall VYRN Shell. |

Run `vyrn-shell setup` to open the installer menu.

## Configuration and themes

Open the settings application:

```bash
vyrn-shell settings
```

The main configuration file is:

```
~/.config/vyrn-shell/config.json
```

Custom themes live in:

```
~/.config/vyrn-shell/themes/<theme-name>/
├── light.css
└── dark.css
```

VYRN also exports theme colors for supported applications under:

```
~/.local/share/vyrn-shell/data/
```

## Development

VYRN Shell is built on the Fabric desktop-shell framework and uses Python, GTK, and CSS. The codebase is organized into modules, services, settings, widgets, window-manager integrations, and installer components.

Please preserve the license and existing copyright notices when redistributing modified versions.

## License

GNU Affero General Public License v3.0. See [LICENSE](LICENSE).
