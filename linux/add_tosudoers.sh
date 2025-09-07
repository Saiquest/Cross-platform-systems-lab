#!/usr/bin/env bash
set -euo pipefail
user="${1:?usage: $0 <username>}"
sudo usermod -aG sudo "$user"
echo "$user ALL=(ALL) NOPASSWD:ALL" | sudo tee "/etc/sudoers.d/$user" >/dev/null
sudo chmod 440 "/etc/sudoers.d/$user"
echo "[OK] $user added to sudoers"