#!/bin/sh
# Povezuje program u ~/.local/bin, pa "git pull" odmah azurira i instaliranu verziju.
set -e
ovde=$(cd "$(dirname "$0")" && pwd)
for alat in python3 ffprobe claude; do
    command -v "$alat" >/dev/null || { echo "Nedostaje: $alat (vidi README)"; exit 1; }
done
mkdir -p "$HOME/.local/bin"
ln -sf "$ovde/filmovi-nfo" "$HOME/.local/bin/filmovi-nfo"
echo "Instalirano. Pokreni: filmovi-nfo"
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) echo "Dodaj ~/.local/bin u PATH." ;; esac
