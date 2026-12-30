#!/usr/bin/env bash
# Installs the whole setup on Arch Linux. Run as your normal user (uses sudo).
# Safe to run again; changed files are backed up before they are replaced.
set -euo pipefail

REPO_URL="${REPO_URL:-https://github.com/T9Tuco/suckless-config.git}"
DIR="${DIR:-$HOME/suckless}"
STAMP=$(date +%Y%m%d-%H%M%S)

PACKAGES=(
    base-devel git libx11 libxft libxinerama
    xorg-server xorg-xinit xorg-xrandr xorg-xset xorg-xsetroot xorg-setxkbmap
    ttf-jetbrains-mono-nerd ttf-firacode-nerd noto-fonts noto-fonts-emoji papirus-icon-theme
    kitty fastfetch feh picom dunst sxhkd flameshot pamixer
    gnome-keyring xdg-desktop-portal xdg-desktop-portal-gtk
)

msg() { printf '\n\033[1m==> %s\033[0m\n' "$*"; }
die() { printf 'error: %s\n' "$*" >&2; exit 1; }

# copy <source> <target> <mode>
copy() {
    if [[ -e $2 ]] && ! cmp -s "$1" "$2"; then
        cp -a "$2" "$2.bak-$STAMP"
        echo "backup: $2.bak-$STAMP"
    fi
    install -Dm"$3" "$1" "$2"
}

main() {
    (( EUID != 0 )) || die "run as your normal user, not as root"
    command -v pacman >/dev/null || die "this installer is for Arch Linux"
    command -v sudo >/dev/null || die "sudo is missing (as root: pacman -S sudo, then allow your user)"

    # keep an existing PulseAudio setup, otherwise use PipeWire for volume keys
    pacman -Qq pulseaudio >/dev/null 2>&1 || PACKAGES+=(pipewire pipewire-pulse wireplumber)

    msg "Installing packages"
    sudo pacman -Syu --needed --noconfirm "${PACKAGES[@]}"

    if [[ -d $DIR/.git ]]; then
        msg "Updating $DIR"
        git -C "$DIR" pull --ff-only || echo "warning: could not update, building the local copy"
    else
        [[ ! -e $DIR ]] || die "$DIR exists but is not a git clone (set DIR=/other/path)"
        msg "Cloning into $DIR"
        git clone "$REPO_URL" "$DIR"
    fi

    for app in dwm dmenu st slstatus; do
        msg "Building $app"
        make -C "$DIR/$app" clean
        make -C "$DIR/$app"
        sudo make -C "$DIR/$app" install
    done

    msg "Installing configs"
    for f in kitty/kitty.conf fastfetch/config.jsonc dunst/dunstrc picom/picom.conf sxhkd/sxhkdrc; do
        copy "$DIR/config/$f" "$HOME/.config/$f" 644
    done
    copy "$DIR/config/sxhkd/volume-notify.sh" "$HOME/.config/sxhkd/volume-notify.sh" 755
    copy "$DIR/bin/headset-bat-daemon" "$HOME/.local/bin/headset-bat-daemon" 755
    copy "$DIR/bin/mullvad-status-daemon" "$HOME/.local/bin/mullvad-status-daemon" 755
    copy "$DIR/xinitrc" "$HOME/.xinitrc" 755

    # startx defaults to the US layout; carry over the console keymap
    if [[ ! -e $HOME/.xinitrc.local ]]; then
        keymap=$(sed -n 's/^KEYMAP=//p' /etc/vconsole.conf 2>/dev/null | tr -d '"' || true)
        case $keymap in
            de_CH*|sg*) echo "setxkbmap ch" > "$HOME/.xinitrc.local" ;;
            de*)        echo "setxkbmap de" > "$HOME/.xinitrc.local" ;;
        esac
    fi

    msg "Done. Log in on a TTY and run: startx"
}

# wrapped in main so a partially downloaded script does nothing
main "$@"
