#!/bin/bash
# Icarus install script
# ThinkPad P1 Gen 5, NVIDIA A1000, Arch + Hyprland, Oxocarbon
# Mobile GIS/Drone workstation

set -e

# Core system
core=(
    base
    base-devel
    linux
    linux-firmware
    linux-zen
    intel-ucode
    sudo
    efibootmgr
    btrfs-progs
    zram-generator
    man-db
    man-pages
)

# GPU - NVIDIA A1000
gpu=(
    nvidia
    nvidia-utils
    nvidia-dkms
)

# Network
network=(
    networkmanager
    openssh
    wpa_supplicant
    ufw
)

# Audio
audio=(
    pipewire
    pipewire-alsa
    pipewire-jack
    pipewire-pulse
    wireplumber
    libpulse
    gst-plugin-pipewire
)

# Hyprland stack
hypr=(
    hyprland
    hyprlock
    hypridle
    hyprpaper
    waybar
    wofi
    dunst
    cliphist
    grimblast-git
    xdg-desktop-portal-hyprland
    xdg-desktop-portal-gtk
)

# Bluetooth
bluetooth=(
    bluez
    bluez-utils
    bluetuith
)

# Terminal / shell
shell=(
    zsh
    kitty
    neovim
    lazygit
    git
    starship
    zoxide
    fzf
    fd
    ripgrep
    bat
    eza
    bottom
    btop
    tldr
    miller
    visidata
    lynx
    macchina
    yazi
    wget
    imagemagick
)

# Fonts
fonts=(
    ttf-jetbrains-mono-nerd
    ttf-dejavu
    ttf-liberation
    noto-fonts
    noto-fonts-cjk
    noto-fonts-emoji
)

# GIS stack
gis=(
    qgis
    gdal
    python-gdal
    pdal
)

# Drone pipeline
drone=(
    perl-image-exiftool
    darktable
    gphoto2
)

# Apps
apps=(
    zen-browser-bin
    mpv
    firefox
    spotify-player
    concord
    swappy
    calcurse
    qutebrowser
    kdenlive
)

# Greeter
greeter=(
    greetd
    greetd-tuigreet
)

# Printing
printing=(
    cups
    cups-pk-helper
    system-config-printer
)

paru -S --needed \
    "${core[@]}" \
    "${gpu[@]}" \
    "${network[@]}" \
    "${audio[@]}" \
    "${hypr[@]}" \
    "${bluetooth[@]}" \
    "${shell[@]}" \
    "${fonts[@]}" \
    "${gis[@]}" \
    "${drone[@]}" \
    "${apps[@]}" \
    "${greeter[@]}" \
    "${printing[@]}"

echo "Done. Don't forget to:"
echo "  - Enable greetd: sudo systemctl enable greetd"
echo "  - Enable NetworkManager: sudo systemctl enable NetworkManager"
echo "  - Enable bluetooth: sudo systemctl enable bluetooth"
echo "  - Enable cups: sudo systemctl enable cups"
echo "  - Enable ufw: sudo ufw enable"
echo "  - Deploy dotfiles from arch-dotfiles repo"
