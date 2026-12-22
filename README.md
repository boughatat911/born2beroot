# Born2beroot

A 42 system administration project: setting up a Linux server in a virtual machine.

This repository contains `monitoring.sh`, a Bash script that sends system information to all terminals with `wall`.

## What it shows

| Field | Source |
|---|---|
| Architecture and kernel | `uname -a` |
| Physical CPUs / vCPUs | `lscpu`, `nproc` |
| Memory usage | `free` |
| Disk usage (without `/boot`) | `df` |
| CPU load | `mpstat` |
| Last boot | `who -b` |
| LVM in use | `lsblk` |
| Established TCP connections | `netstat` |
| Logged-in users | `users` |
| IP and MAC address | `hostname -I`, `ip link` |
| Number of `sudo` commands | `journalctl` |

## Installation (Debian)

```bash
sudo apt install sysstat net-tools
sudo cp monitoring.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/monitoring.sh
```

## Run every 10 minutes

Open root's crontab with `sudo crontab -e` and add:

```
*/10 * * * * /usr/local/bin/monitoring.sh
```
