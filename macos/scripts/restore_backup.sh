#!/usr/bin/env bash
set -euo pipefail
ARCHIVE="${1:?usage: $0 <archive.tar.gz>}"
DEST=${2:-/}
( command -v bsdtar >/dev/null && bsdtar -xzf "$ARCHIVE" -C "$DEST" ) || tar -xzf "$ARCHIVE" -C "$DEST"
echo "[OK] Restored $ARCHIVE to $DEST"