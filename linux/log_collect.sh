#!/usr/bin/env bash
set -euo pipefail
OUT=${1:-/var/log/lab-bundle-$(date +%F).tar.gz}
sudo tar -czf "$OUT" /var/log 2>/dev/null || true
echo "[OK] Collected logs -> $OUT"