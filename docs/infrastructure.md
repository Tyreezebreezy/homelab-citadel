# Infrastructure

## Hardware

| Part | Detail |
|---|---|
| Machine | Dell OptiPlex 3060 SFF |
| CPU | Intel Core i7-8700, 6 cores / 12 threads |
| Memory | 16 GB |
| Graphics | Intel UHD 630, used for Quick Sync |
| System drive | Patriot P320 512 GB NVMe |
| Data drives | Crucial BX500 1 TB SSD, 8 TB USB disk |
| Network | Realtek RTL8111 gigabit |

## Virtualization
Proxmox VE 9 on the host. Most services run in LXC containers, grouped by job, and Docker Compose runs inside the containers that need it. The containers run Debian, except two that run Ubuntu (VPN and media). There's also one virtual machine for games that stays off until I want it.

| Guest | Job |
|---|---|
| CT100 | DNS |
| CT101 | VPN and dynamic DNS |
| CT102 | Password manager |
| CT103 | Monitoring and daily apps |
| CT104 | Photos |
| CT105 | ELYSIUM media stack and reverse proxy |
| CT109 | Drive health, started on a schedule |
| CT112 | Utilities |
| CT113 | Git (I call it Forge) |
| VM115 | Games |

## Storage
- The NVMe holds Proxmox and most guest disks. The Git container's disks are on the SSD.
- The SSD also holds backups and a restic repository.
- The 8 TB disk holds media, plus a second copy of some backups.
- Drives mount by UUID. The empty mount folders are locked with `chattr +i`, so nothing gets written to the system drive if a disk is missing.

[![Proxmox node summary](../assets/screenshots/virtualization/proxmox-node.png)](../assets/screenshots/virtualization/proxmox-node.png)

*Node summary.*
