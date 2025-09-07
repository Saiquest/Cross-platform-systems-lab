#!/usr/bin/env bash
set -euo pipefail
pkgs=(git vim htop curl unzip ufw)
if command -v apt >/dev/null; then
sudo apt update && sudo apt install -y "${pkgs[@]}"
elif command -v dnf >/dev/null; then
sudo dnf install -y "${pkgs[@]}"
else
echo "Unsupported package manager"; exit 1
fi
sudo ufw allow OpenSSH || true
sudo ufw --force enable || true
printf "[OK] Packages installed; UFW enabled
"