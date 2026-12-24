#!/usr/bin/env bash
# Installs Spectra on Ubuntu, Debian, Zorin and other apt based distros.
set -euo pipefail

main() {
    local base="${SPECTRA_BASE:-https://raw.githubusercontent.com/farhanishrakjess-web/spectra/main/linux}"
    local here tmp pkgs
    command -v apt-get >/dev/null || { echo "This installer needs apt." >&2; exit 1; }

    pkgs="python3-gi python3-gi-cairo python3-numpy gir1.2-gtk-3.0 playerctl mpc curl"
    command -v cava >/dev/null || pkgs="$pkgs cava"
    command -v pactl >/dev/null || pkgs="$pkgs pulseaudio-utils"
    sudo apt-get update
    sudo apt-get install -y $pkgs

    tmp=$(mktemp)
    here=$(dirname "${BASH_SOURCE[0]:-/nonexistent/x}")
    if [ -f "$here/spectra" ]; then
        cp "$here/spectra" "$tmp"
    else
        curl -fsSL "$base/spectra" -o "$tmp"
    fi
    install -Dm755 "$tmp" "$HOME/.local/bin/spectra"
    rm -f "$tmp"

    mkdir -p "$HOME/.local/share/applications"
    cat > "$HOME/.local/share/applications/spectra.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Spectra
Exec="$HOME/.local/bin/spectra"
Icon=multimedia-volume-control
Categories=AudioVideo;Audio;
DESKTOP

    echo "Installed. Run: ~/.local/bin/spectra (or open 'Spectra' from the app menu)"
}

main "$@"
