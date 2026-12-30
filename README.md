# suckless-config

My personal Arch Linux desktop: dwm, dmenu, st and slstatus, patched and configured to my liking, plus everything around them. One command installs the whole setup.

Configuration stays minimal and lives in C header files, as suckless intends.

## Install

On a fresh Arch Linux, logged in as your normal user with `sudo` rights:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/T9Tuco/suckless-config/main/install.sh)
```

Then run `startx` from a TTY.

The script

1. installs all packages (this includes a full system upgrade),
2. clones the repo to `~/suckless`,
3. builds and installs dwm, dmenu, st and slstatus,
4. copies the configs into your home directory. Existing files that differ are backed up as `*.bak-<timestamp>`.

Running it again updates an existing install.

### After installing

| What | How |
|---|---|
| Monitors | Add your `xrandr` line to `~/.xinitrc.local` |
| Keyboard layout | German and Swiss console keymaps are carried over, otherwise add `setxkbmap <layout>` to `~/.xinitrc.local` |
| Wallpaper | Save it as `~/Pictures/wallpaper.jpg` |
| NVIDIA | Install the driver yourself |
| Headset battery | Install `hyper-headset-git` (AUR), otherwise the bar shows `n/a` |
| VPN status | Install `mullvad-vpn-daemon`, otherwise the bar shows `n/a` |

## Preview

*Wine theme: fastfetch in st, slstatus showing CPU, RAM, disk, date and time. Kenpachi Zaraki wallpaper (Bleach: TYBW).*

![Wine theme](preview.png)

*Void theme: fastfetch in st, slstatus with headset battery and Mullvad status. Yoru wallpaper (Chainsaw Man manga).*

![Void theme](fastfetch.png)

## What is included

| Component | Purpose |
|---|---|
| `dwm` | Window manager with gaps and bar padding |
| `dmenu` | Application launcher |
| `st` | Simple terminal with scrollback (2000 lines) and transparency |
| `slstatus` | Status bar: headset, VPN, CPU, RAM, disk, date, time |
| `config/kitty` | Default terminal, same look as st |
| [`config/vscodium`](config/vscodium/README.md) | Void theme for VSCodium (manual install) |
| `config/fastfetch` | System info |
| `config/dunst` | Notifications |
| `config/picom` | Compositor |
| `config/sxhkd` | Volume keys with notification |
| `bin/` | Status daemons feeding slstatus |
| `xinitrc` | Session start |
| `install.sh` | Installer |

## Keybindings

The modifier is `Alt` (Mod1).

| Keys | Action |
|---|---|
| Alt + p | Open dmenu |
| Alt + Shift + Return | Open terminal (kitty) |
| Alt + j / k | Focus next / previous window |
| Alt + h / l | Resize master area |
| Alt + i / d | More / fewer windows in master area |
| Alt + Return | Promote window to master |
| Alt + t / f / m | Tiled / floating / monocle layout |
| Alt + Shift + Space | Toggle floating for window |
| Alt + b | Toggle bar |
| Alt + 1-8 | Switch to tag |
| Alt + Shift + 1-8 | Move window to tag |
| Alt + , / . | Focus other monitor |
| Alt + - / = | Decrease / increase gaps |
| Alt + Shift + r | Screenshot (flameshot) |
| Alt + Shift + c | Close window |
| Alt + Shift + q | Quit dwm |
| Volume keys | Raise, lower, mute |

In st, the mouse wheel scrolls through the history. In kitty, use the wheel or Shift + PageUp / PageDown.

## Themes

dwm themes live in `dwm/Themes/`, st themes in `st/Themes/`. The active theme is `void`.

dwm: `void`, `wine`, `gray`, `navy`, `nord`, `purple`, `red`, `sode_no_shirayuki`, `turquoise`, `white`
st: `void`, `sode_no_shirayuki`, `ashes-dark`, `original`

To switch, change the include in `dwm/config.h` or `st/config.h`:

```c
#include "Themes/navy.h"
```

and rebuild:

```bash
cd ~/suckless/dwm && make clean && make && sudo make install
```

## Notes

- Changes go into `config.h`. The `config.def.h` files are kept as reference.
- Patches are stored in `dwm/Patches/` and `st/Patches/`.
