#!/usr/bin/env bash
set -euo pipefail
sudo mkdir -p /srv/labshare
sudo groupadd -f lab
sudo chgrp lab /srv/labshare
sudo chmod 2775 /srv/labshare # setgid ensures group inheritance
printf "[OK] /srv/labshare ready (group lab, setgid)
"