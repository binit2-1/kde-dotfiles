<div align="center">

# kde-dotfiles

**Fedora KDE in Catppuccin Mocha with a mauve accent. Square corners, one slim panel, one install command.**

![Fedora 44](https://img.shields.io/badge/Fedora-44-cba6f7?style=for-the-badge&logo=fedora&logoColor=1e1e2e&labelColor=1e1e2e)
![KDE Plasma 6.8](https://img.shields.io/badge/Plasma-6.8-cba6f7?style=for-the-badge&logo=kde&logoColor=cba6f7&labelColor=1e1e2e)
![Wayland](https://img.shields.io/badge/Wayland-cba6f7?style=for-the-badge&logo=wayland&logoColor=1e1e2e&labelColor=1e1e2e)
![Catppuccin Mocha](https://img.shields.io/badge/Catppuccin-Mocha-cba6f7?style=for-the-badge&labelColor=1e1e2e)

![desktop with the Geist Pixel clock and fastfetch](docs/screenshots/hero.jpg)

[Install](#install) · [Gallery](#gallery) · [What you get](#what-you-get) · [Troubleshooting](#troubleshooting)

</div>

## Information

| | |
|---|---|
| **OS** | Fedora 44 |
| **Desktop** | KDE Plasma 6.8 on Wayland (KWin) |
| **Panel** | One slim bottom panel, always visible |
| **Launcher** | rofi on <kbd>Alt</kbd>+<kbd>Space</kbd> |
| **Terminal** | Ghostty, no title bar, 1px mauve border, frosted blur |
| **Shell** | zsh |
| **Fetch** | fastfetch with a random picture each run |
| **Prompt** | Starship (Catppuccin Mocha palette) |
| **Monitor** | btop (Catppuccin Mocha) |
| **Colours** | Catppuccin Mocha, mauve accent |
| **Icons** | Papirus-Dark with mauve folders |
| **Cursor** | Catppuccin Mocha Mauve |
| **Fonts** | Iosevka (terminal), Geist Pixel Square (desktop clock) |
| **Wallpaper** | `dark-waves.jpg` |

## Gallery

| | |
|:---:|:---:|
| ![clean desktop with the clock](docs/screenshots/clean.jpg) | ![rofi launcher](docs/screenshots/rofi.jpg) |
| Clean desktop and Geist Pixel clock | rofi launcher (<kbd>Alt</kbd>+<kbd>Space</kbd>) |
| ![rofi power menu](docs/screenshots/power.jpg) | ![square notification](docs/screenshots/notification.png) |
| rofi power menu (<kbd>Meta</kbd>+<kbd>Esc</kbd>) | Square popups with a mauve border |
| ![Obsidian with Catppuccin Mocha](docs/screenshots/obsidian.jpg) | ![Zed with Catppuccin Mocha](docs/screenshots/zed.jpg) |
| Obsidian: Catppuccin Mocha, Iosevka | Zed: Catppuccin Mocha, Iosevka |
| ![mauve folder icons](docs/screenshots/folders.png) | ![splash screen](docs/screenshots/splash.png) |
| Papirus with Catppuccin mauve folders | Catppuccin splash screen |

## Install

```bash
git clone https://github.com/binit2-1/kde-dotfiles ~/kde-dotfiles
cd ~/kde-dotfiles
./install.sh
```

Then log out and back in once. That picks up the cursor and the <kbd>Alt</kbd>+<kbd>Space</kbd> shortcut.

It is safe to run twice. Before it replaces any file, it copies the old one to `~/.kde-dotfiles-backup/<date-time>/`.

<details>
<summary><b>Options</b></summary>

```bash
./install.sh --dry-run            # show what would happen, change nothing
./install.sh --only fastfetch     # run just one module
./install.sh --skip packages      # do not run dnf
./install.sh --no-restart         # do not restart the panels
```

Modules (in `modules/`): `packages`, `icons`, `colors`, `panels`, `terminal`, `cli-themes`, `fastfetch`, `downloads-sorter`, `wallpaper`, `rofi`.

</details>

<details>
<summary><b>Needs</b></summary>

- Fedora with `sudo` (for `dnf`), Plasma 6, Ghostty.
- `git` and internet once, to build the mauve folder icons. Without it you keep plain Papirus-Dark.
- On another distro, install `papirus-icon-theme chafa ImageMagick fastfetch python3-pillow rofi btop eza` yourself and run `./install.sh --skip packages`.

</details>

<details>
<summary><b>Login screen (needs sudo)</b></summary>

The login screen lives in a system folder, so it needs `sudo`:

```bash
sudo bash files/sddm/apply-sddm-mocha.sh
```

It only works with the SDDM theme `silent`. The script backs up the theme's settings first.

</details>

<details>
<summary><b>Firefox</b></summary>

Install the [Catppuccin Mocha Mauve theme](https://addons.mozilla.org/firefox/addon/catppuccin-mocha-mauve-git/) from Firefox Add-ons.

</details>

<details>
<summary><b>Uninstall</b></summary>

```bash
./uninstall.sh
```

This puts your newest backup back and removes the scripts and timer.

</details>

## What you get

| Part | What it does |
|---|---|
| **Desktop clock** | Clock in the middle of the desktop: Geist Pixel Square, 24-hour, short date (`Sat 5 Dec`). |
| **Panel** | One slim bottom panel, always visible: launcher, app icons, system tray, clock. |
| **Tray** | Only wifi, Bluetooth, volume, clipboard and battery. |
| **Notifications** | Pop up at the top right, square with a mauve border. |
| **Launcher** | rofi in Catppuccin Mocha opens with <kbd>Alt</kbd>+<kbd>Space</kbd> and replaces KRunner. Press it again to close. |
| **rofi tools** | <kbd>Meta</kbd>+<kbd>Esc</kbd> power menu (lock, sleep, log out, reboot, shut down), <kbd>Meta</kbd>+<kbd>.</kbd> emoji picker, <kbd>Meta</kbd>+<kbd>V</kbd> clipboard history, <kbd>Meta</kbd>+<kbd>C</kbd> calculator (Enter on the answer copies it). |
| **Colours** | Catppuccin Mocha with a mauve accent for apps, panels, title bar, cursor, GTK apps, terminal and btop. |
| **Icons** | Papirus-Dark with mauve folders at every size. |
| **Terminal** | Ghostty with Iosevka, no title bar and a thin mauve border (`~/.config/ghostty/border.css`). |
| **Blur** | Ghostty (75% opaque) and rofi have frosted blur behind them, with square corners ([Better Blur DX](https://github.com/xarblu/kwin-effects-better-blur-dx), installed from its Fedora COPR). After a Plasma update the blur can stop until the COPR catches up: run `sudo dnf upgrade`, then log out and in. |
| **Moving windows** | <kbd>Meta</kbd>+left-drag moves a window, <kbd>Meta</kbd>+right-drag resizes it (Alt stays free for apps like Figma). |
| **Window buttons** | Yellow, green and red dots on the right (apps other than the terminal). |
| **Window effects** | Magic Lamp when minimising, wobbly windows when dragging. |
| **Corners** | Square popups, tooltips and launcher. |
| **Screens** | Catppuccin splash, lock screen with dark-waves, Mocha login screen. |
| **Wallpaper** | `dark-waves.jpg` (in `assets/wallpapers/`). Pick another with `WALLPAPER=<path> ./install.sh --only wallpaper`. |
| **Obsidian** | Catppuccin Mocha with a mauve accent and Iosevka in every vault (close Obsidian before installing). |
| **Herdr** | Catppuccin Mocha theme with a mauve accent, Iosevka for terminals and panels. |
| **Terminal tools** | Catppuccin Mocha for the Starship prompt, `bat`, `delta` (git diffs, with line numbers), `lazygit` and `yazi`. Plus `cava` (audio visualiser, Catppuccin gradient) and `pipes.sh` (screensaver). |
| **fastfetch** | Shows a random picture from a folder every time you run it. |
| **Downloads sorter** | Every 15 minutes, loose files in `~/Downloads` move into folders by type. |

<details>
<summary><b>The fastfetch logo</b></summary>

- **Add a picture:** drop any image into `~/Downloads/Assets/kde/`. It joins the shuffle by itself.
- **Make it smaller or bigger:** `FF_ART_ROWS=14 fastfetch` (default 18).
- **Ghostty** shows the real picture. Other terminals show coloured text art. Force the text art: `FF_ART_STYLE=ascii fastfetch`.
- Pictures are cropped to a square, never stretched.

</details>

<details>
<summary><b>What is in this repo</b></summary>

```
install.sh  uninstall.sh   the two commands you run
modules/                   one small script per feature
lib/common.sh              backup and copy helpers
files/                     configs, scripts, icon themes, colour scheme, cursor, fonts
assets/kde/                the fastfetch pictures
assets/wallpapers/         wallpaper images
docs/screenshots/          pictures used in this README
```

</details>

## Good to know

- Made on a 2880x1620 screen at 1.4 scale. On another screen the panel and clock may need small tweaks.
- Panels are only written while plasmashell is stopped, so the installer restarts it. If something looks odd, log out and back in.
- Not included: my full wallpaper collection (only `dark-waves.jpg`).

## Troubleshooting

- **Icons look wrong:** run `./install.sh --only icons`, then log out and in.
- **fastfetch shows no picture:** make sure `~/.local/bin` is in your `PATH` and `~/Downloads/Assets/kde/` has images.
- **Popups look wrong:** `plasma-apply-desktoptheme default` goes back to Breeze.
- **Panels did not change:** run `./install.sh --only panels` and log out and in.
- **Meta+drag clashes with something:** System Settings → Window Management → Window Behavior → Window Actions → Modifier key.

## Credits

[Catppuccin](https://github.com/catppuccin) (colours, cursor, folders, splash, btop, rofi palette) · [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) · [Geist Pixel](https://github.com/vercel/geist-font) (SIL OFL) · [Iosevka](https://github.com/be5invis/Iosevka)
