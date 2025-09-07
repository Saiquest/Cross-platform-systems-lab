#!/usr/bin/env bash
set -euo pipefail
SRC=${1:-/etc}
DST=${2:-$HOME/Backups/etc-$(date +%F).tar.gz}
mkdir -p "$(dirname "$DST")"
( command -v gtar >/dev/null && gtar -czf "$DST" "$SRC" ) || tar -czf "$DST" "$SRC"
echo "[OK] Backup -> $DST"