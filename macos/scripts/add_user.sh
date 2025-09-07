#!/usr/bin/env bash
set -euo pipefail
user="${1:?usage: $0 <username>}"
sudo sysadminctl -addUser "$user" -password -