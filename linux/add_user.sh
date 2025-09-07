#!/usr/bin/env bash
set -euo pipefail
user="${1:?usage: $0 <username>}"
if id "$user" &>/dev/null; then
echo "[INFO] User $user already exists"
else
sudo useradd -m -s /bin/bash "$user"
sudo passwd "$user"
echo "[OK] Created user: $user"
fi