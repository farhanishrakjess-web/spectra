#!/usr/bin/env bash
# Installs cava 3.1 on Ubuntu, Debian, Zorin and other apt based distros.
set -euo pipefail

main() {
    local base="${CAVA31_BASE:-https://raw.githubusercontent.com/farhanishrakjess-web/cava3.1/main}"
    local here tmp pkgs
    command -v apt-get >/dev/null || { echo "This installer needs apt." >&2; exit 1; }

    pkgs="python3-gi python3-gi-cairo python3-numpy gir1.2-gtk-3.0 playerctl mpc curl"
    command -v cava >/dev/null || pkgs="$pkgs cava"
    command -v pactl >/dev/null || pkgs="$pkgs pulseaudio-utils"
    sudo apt-get update
    sudo apt-get install -y $pkgs

    tmp=$(mktemp)
    here=$(dirname "${BASH_SOURCE[0]:-/nonexistent/x}")
    if [ -f "$here/cava3.1" ]; then
        cp "$here/cava3.1" "$tmp"
    else
        curl -fsSL "$base/cava3.1" -o "$tmp"
    fi
    install -Dm755 "$tmp" "$HOME/.local/bin/cava3.1"
    rm -f "$tmp"

    mkdir -p "$HOME/.local/share/applications"
    cat > "$HOME/.local/share/applications/cava3.1.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=cava 3.1
Exec="$HOME/.local/bin/cava3.1"
Icon=multimedia-volume-control
Categories=AudioVideo;Audio;
DESKTOP

    echo "Installed. Run: ~/.local/bin/cava3.1 (or open 'cava 3.1' from the app menu)"
}

main "$@"
