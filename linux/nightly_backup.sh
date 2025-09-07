#!/usr/bin/env bash
set -euo pipefail
SRC=${1:-/etc}
DST=${2:-/var/backups/etc-$(date +%F).tar.gz}
sudo mkdir -p "$(dirname "$DST")"
sudo tar -czf "$DST" "$SRC"
echo "[OK] Backup -> $DST"