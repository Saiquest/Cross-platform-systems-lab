| Task | Linux | Windows | macOS |
|---|---|---|---|
| Add user | `useradd`/`passwd` | `New-LocalUser` | `sysadminctl -addUser` |
| Packages | `apt` or `dnf` | `winget install` | `brew install` |
| Backup | `tar` + cron | `robocopy` + Task Scheduler | `tar/gtar` + cron |
| Logs | `/var/log/*` | Event Viewer / `wevtutil` | `/var/log/system.log` |
| Firewall | `ufw` | Windows Defender FW | PF (advanced) |