#!/bin/sh
# Installed by suckless-config. Put machine specific settings (monitors,
# keyboard layout, extra programs) into ~/.xinitrc.local.

export XCURSOR_SIZE=24
export XDG_CURRENT_DESKTOP=X-Generic

xsetroot -cursor_name left_ptr
xset -dpms
xset s off
xset s noblank

[ -f "$HOME/.xinitrc.local" ] && . "$HOME/.xinitrc.local"

# Wallpaper: ~/Pictures/wallpaper.jpg if present, otherwise a solid colour
if [ -f "$HOME/Pictures/wallpaper.jpg" ]; then
    feh --bg-scale "$HOME/Pictures/wallpaper.jpg" &
else
    xsetroot -solid "#080808"
fi

picom --config "$HOME/.config/picom/picom.conf" -b &

dbus-update-activation-environment --systemd DISPLAY XAUTHORITY XDG_CURRENT_DESKTOP &
/usr/lib/xdg-desktop-portal-gtk &
/usr/lib/xdg-desktop-portal &

eval "$(gnome-keyring-daemon --start --components=pkcs11,secrets,ssh)"
export GNOME_KEYRING_CONTROL SSH_AUTH_SOCK

dunst &
"$HOME/.local/bin/headset-bat-daemon" &
"$HOME/.local/bin/mullvad-status-daemon" &
slstatus &
sxhkd -c "$HOME/.config/sxhkd/sxhkdrc" &

exec dwm
