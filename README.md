# kde-dotfiles

My Fedora KDE desktop in one folder. Run one command and get the same setup.

Tested on: Fedora 44, KDE Plasma 6.8.3, Wayland, Ghostty, zsh.

## What you get

| Part | What it does |
|---|---|
| **Desktop clock** | Clock in the middle of the desktop: Geist Pixel Square, 24-hour, short date (`Sat 5 Dec`). |
| **Panel** | One slim bottom panel, always visible: launcher, app icons, system tray, clock. The old top bar is gone. |
| **Tray** | Only wifi, Bluetooth, volume, clipboard and battery. |
| **Notifications** | Pop up at the top right and no longer get cut off. |
| **Wallpaper** | `dark-waves.jpg`, a dark Mocha-toned image (in `assets/wallpapers/`). Add more files there and use `WALLPAPER=<path> ./install.sh --only wallpaper` to pick another. |
| **Launcher** | rofi in Catppuccin Mocha opens with **Alt+Space** and replaces KRunner. Press it again to close. |
| **Colours** | Catppuccin Mocha with a Mauve accent for apps, panels, title bar, cursor, GTK apps and terminal. |
| **Icons** | Papirus-Dark with mauve folders (Dolphin is fully coloured). |
| **Terminal** | Ghostty with Catppuccin Mocha and the Iosevka font, no title bar, thin 1px mauve border (`~/.config/ghostty/border.css`) (move with Alt+left-drag, resize with Alt+right-drag). |
| **Window buttons** | Yellow, green and red dots on the right (other apps). |
| **Corners** | Square popups, tooltips and launcher, with a thin mauve border. |
| **Screens** | Catppuccin splash, lock screen with dark-waves, Mocha login screen. |
| **fastfetch** | Shows a random picture from a folder every time you run it. |
| **Downloads sorter** | Every 15 minutes, loose files in `~/Downloads` move into folders by type. |

![bottom panel](docs/screenshots/bottom-panel.png)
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

Modules (in `modules/`): `packages`, `icons`, `colors`, `panels`, `terminal`, `fastfetch`, `downloads-sorter`, `wallpaper`, `rofi`.

The `colors` module needs `git` and internet once, to build the mauve folder icons. Without it, you keep plain Papirus-Dark. The new cursor shows up after you log out and in.

It is safe to run twice. Before it replaces any file, it copies the old one to `~/.kde-dotfiles-backup/<date-time>/`.

Needs: Fedora with `sudo` (for `dnf`), Plasma 6, Ghostty. If you use another distro, install `papirus-icon-theme chafa ImageMagick fastfetch python3-pillow rofi` yourself and run `./install.sh --skip packages`.

## Login screen

The login screen lives in a system folder, so it needs `sudo`:

```bash
sudo bash files/sddm/apply-sddm-mocha.sh
```

It only works with the SDDM theme `silent`. The script backs up the theme's settings first.

## Firefox

Install the [Catppuccin Mocha Mauve theme](https://addons.mozilla.org/firefox/addon/catppuccin-mocha-mauve-git/) from Firefox Add-ons.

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
files/                     the configs, scripts, icon themes, colour scheme, cursor
assets/kde/                the fastfetch pictures
assets/wallpapers/         wallpaper images
docs/screenshots/          pictures used in this README
```

## Good to know

- The panel was made on a 2880x1620 screen at 1.4 scale. On another screen it may need small tweaks.
- The panels are only written while plasmashell is stopped, so the installer restarts it. If something looks odd, log out and back in.
- Not included: liquid-glass blur, and my 1.9 GB wallpaper collection (only `dark-waves.jpg` is included).

## Troubleshooting

- **Icons look wrong:** run `./install.sh --only icons`, then log out and in.
- **fastfetch shows no picture:** make sure `~/.local/bin` is in your `PATH` and `~/Downloads/Assets/kde/` has images.
- **Popups look wrong:** `plasma-apply-desktoptheme default` goes back to Breeze.
- **Panels did not change:** run `./install.sh --only panels` and log out and in.
