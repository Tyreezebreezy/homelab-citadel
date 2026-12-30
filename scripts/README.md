# Scripts

These run on my own setup. Addresses, account names and IDs are replaced.

| Script | What it does |
|---|---|
| [pull-backups.ps1](pull-backups.ps1) | Weekly copy of the server's backups to my PC over read-only SFTP, with SHA-256 verification. It deletes local files the server no longer lists, so give it its own folder. The job-monitoring ping is left out of this copy |
| [require-data-drive.sh](require-data-drive.sh) | Proxmox pre-start hook. The media container won't start without its drive |
| [docker-proxy-firewall.sh](docker-proxy-firewall.sh) | Limits the Docker socket proxy to one caller |

Other scripts on the server (health checks, VPN guard, backup jobs) are described in the docs but not published.
