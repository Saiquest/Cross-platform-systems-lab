#!/usr/bin/env bash
set -euo pipefail
services=(ssh cron)
for s in "${services[@]}"; do
if systemctl is-active --quiet "$s"; then
echo "[OK] $s running"
else
echo "[WARN] $s not running; starting..."; sudo systemctl start "$s"
fi
done