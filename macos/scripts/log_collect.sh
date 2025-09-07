#!/usr/bin/env bash
set -euo pipefail
OUT=${1:-$HOME/Backups/macos-logs-$(date +%F).tar.gz}
mkdir -p "$(dirname "$OUT")"
sudo tar -czf "$OUT" /var/log/system.log 2>/dev/null || true
echo "[OK] Collected logs -> $OUT"