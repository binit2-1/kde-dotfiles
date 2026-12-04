# kde-dotfiles

My Fedora KDE desktop in one folder. Run one command and get the same setup.

Tested on: Fedora 44, KDE Plasma 6.8.3, Wayland, Ghostty, zsh.

## What you get

| Part | What it does |
|---|---|
| **Dock** | Punchi Dock with macOS-style icons. Click an app again to jump to its next window. Hover to see all windows side by side. |
| **Top bar** | Launcher pill (left), clock in a black pill (middle), system tray (right). |
| **Tray** | Wi-Fi, Bluetooth, volume, clipboard and battery each open their own small drawer. |
| **Notifications** | Pop up at the top right and no longer get cut off. |
| **Colours** | Catppuccin Mocha with a Mauve accent for apps, panels, title bar, cursor, GTK apps and terminal. |
| **Icons** | Papirus-Dark with mauve folders (Dolphin is fully coloured). The dock uses YAMIS icons. |
| **Terminal** | Ghostty with Catppuccin Mocha and the Iosevka font. |
| **Window buttons** | Yellow, green and red dots on the right. |
| **fastfetch** | Shows a random picture from a folder every time you run it. |
| **Downloads sorter** | Every 15 minutes, loose files in `~/Downloads` move into folders by type. |

![top bar](docs/screenshots/top-bar.png)
![fastfetch](docs/screenshots/fastfetch.png)

## Install

```bash
git clone <this repo> ~/kde-dotfiles
cd ~/kde-dotfiles
./install.sh
```

Useful options:

```bash
./install.sh --dry-run            # show what would happen, change nothing
./install.sh --only fastfetch     # run just one module
./install.sh --skip packages      # do not run dnf
./install.sh --no-restart         # do not restart the panels
```

Modules (in `modules/`): `packages`, `icons`, `colors`, `plasmoids`, `panels`, `terminal`, `fastfetch`, `downloads-sorter`.

The `colors` module needs `git` and internet once, to build the mauve folder icons. Without it, you keep plain Papirus-Dark. The new cursor shows up after you log out and in.

It is safe to run twice. Before it replaces any file, it copies the old one to `~/.kde-dotfiles-backup/<date-time>/`.

Needs: Fedora with `sudo` (for `dnf`), Plasma 6, Ghostty. If you use another distro, install `papirus-icon-theme chafa ImageMagick fastfetch python3-pillow` yourself and run `./install.sh --skip packages`.

## Uninstall

```bash
./uninstall.sh
```

This puts your newest backup back and removes the scripts and timer.

## The fastfetch logo

- **Add a picture:** drop any image into `~/Downloads/Assets/kde/`. It joins the shuffle by itself.
- **Make it smaller or bigger:** `FF_ART_ROWS=14 fastfetch` (default 18).
- **Ghostty** shows the real picture. Other terminals show coloured text art. Force the text art: `FF_ART_STYLE=ascii fastfetch`.
- Pictures are cropped to a square, never stretched.

## What is in this repo

```
install.sh  uninstall.sh   the two commands you run
modules/                   one small script per feature
lib/common.sh              backup and copy helpers
files/                     the configs, scripts, plasmoids, icon themes
patches/                   the two changes I made to Punchi Dock (already applied in files/)
assets/kde/                the fastfetch pictures
docs/screenshots/          pictures used in this README
```

## Good to know

- The panel layout was made on a 2880x1620 screen at 1.4 scale. On another screen the panels may need small tweaks.
- The panels are only written while plasmashell is stopped, so the installer restarts it. If something looks odd, log out and back in.
- The wide grey strip behind the top-bar pills is still neutral grey, not Mocha. I could not recolour it yet.
- Not included: liquid-glass blur for the top bar, a Punchi Menu theme, and my 1.9 GB wallpaper folder.
- Panel Colorizer and Punchi Dock belong to their authors. See the `LICENSE` files in `files/plasmoids/`.

## Troubleshooting

- **Icons look wrong:** run `./install.sh --only icons`, then log out and in.
- **fastfetch shows no picture:** make sure `~/.local/bin` is in your `PATH` and `~/Downloads/Assets/kde/` has images.
- **Panels did not change:** run `./install.sh --only panels` and log out and in.
