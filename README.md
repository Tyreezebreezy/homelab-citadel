![Home Lab - CITADEL](assets/branding/banner.png)

# Home Lab - [CITADEL]
**Self-Hosted Infrastructure, Networking & Security**

CITADEL is my home server. It's a small Dell desktop running Proxmox, with DNS, VPN, a password manager, monitoring, my own Git server, media and a handful of everyday apps split into containers by job.

I built it because I like owning my stuff. Self-hosting is mostly about privacy, ownership and being able to make things work the way I want. It's also where I practice the networking, Linux and security work I want to do for a living.

It started out as "BreezyServer". Since then it has been audited, reorganized, rebuilt after a failing drive and documented page by page.

## Engineering projects
| Project | What it involved |
|---|---|
| [Infrastructure Recovery & Backup System](projects/infrastructure-recovery.md) | Moving off a failing system drive, test restores first, then verified backups |
| [FORGE - Self-Hosted Git Infrastructure](projects/forge-git-infrastructure.md) | A dedicated Git container with its own data volume and backup job |
| [DNS & Reverse Proxy Infrastructure](projects/dns-and-reverse-proxy.md) | Pi-hole, Unbound with DNSSEC, name-based routing and a DHCP fault I traced |
| [WireGuard Remote Access](projects/wireguard-remote-access.md) | Replacing public exposure with VPN-only access |
| [Infrastructure Monitoring](projects/infrastructure-monitoring.md) | Service checks and a host health script on a systemd timer |
| [Infrastructure Documentation & Maintenance](projects/documentation-and-maintenance.md) | A lab book with commands, schedules and troubleshooting |
| [ELYSIUM - Self-Hosted Media Infrastructure](projects/elysium-media-infrastructure.md) | Supporting project: service dependencies, VPN isolation and Quick Sync |

## Hardware
Dell OptiPlex 3060 SFF, Intel i7-8700, 16 GB RAM, Intel UHD 630, 512 GB NVMe, 1 TB SSD and an 8 TB USB disk. [Details](docs/infrastructure.md)

## Technology stack
| Area | Tools |
|---|---|
| Virtualization | <img src="assets/logos/proxmox.png" width="20" height="20" alt=""> Proxmox VE &nbsp; LXC |
| Operating systems | <img src="assets/logos/debian.png" width="20" height="20" alt=""> Debian &nbsp; <img src="assets/logos/ubuntu.png" width="20" height="20" alt=""> Ubuntu &nbsp; <img src="assets/logos/linux.png" width="20" height="20" alt=""> Linux |
| Containers | <img src="assets/logos/docker.png" width="20" height="20" alt=""> Docker Compose |
| Networking | <img src="assets/logos/pi-hole.png" width="20" height="20" alt=""> Pi-hole &nbsp; <img src="assets/logos/unbound.png" width="20" height="20" alt=""> Unbound &nbsp; <img src="assets/logos/wireguard.png" width="20" height="20" alt=""> WireGuard &nbsp; <img src="assets/logos/nginx-proxy-manager.png" width="20" height="20" alt=""> Nginx Proxy Manager |
| Security | <img src="assets/logos/vaultwarden.png" width="20" height="20" alt=""> Vaultwarden &nbsp; <img src="assets/logos/gluetun.png" width="20" height="20" alt=""> Gluetun |
| Backup | <img src="assets/logos/proxmox.png" width="20" height="20" alt=""> vzdump &nbsp; <img src="assets/logos/restic.png" width="20" height="20" alt=""> restic |
| Monitoring | <img src="assets/logos/uptime-kuma.png" width="20" height="20" alt=""> Uptime Kuma &nbsp; <img src="assets/logos/glances.png" width="20" height="20" alt=""> Glances &nbsp; <img src="assets/logos/scrutiny.png" width="20" height="20" alt=""> Scrutiny |
| Development | <img src="assets/logos/gitea.png" width="20" height="20" alt=""> Gitea |
| Documentation | <img src="assets/logos/obsidian.png" width="20" height="20" alt=""> Obsidian &nbsp; <img src="assets/logos/silverbullet.png" width="20" height="20" alt=""> SilverBullet |
| Media | <img src="assets/logos/jellyfin.png" width="20" height="20" alt=""> Jellyfin &nbsp; <img src="assets/logos/sonarr.png" width="20" height="20" alt=""> Sonarr &nbsp; <img src="assets/logos/radarr.png" width="20" height="20" alt=""> Radarr &nbsp; <img src="assets/logos/prowlarr.png" width="20" height="20" alt=""> Prowlarr &nbsp; <img src="assets/logos/tdarr.png" width="20" height="20" alt=""> Tdarr |

## How it fits together
- Proxmox runs LXC containers grouped by job, and Docker Compose runs the apps inside the ones that need it.
- Pi-hole answers local names and Nginx Proxy Manager routes them.
- From outside, I come in through WireGuard.
- Backups go to separate drives, and a weekly verified copy goes to my PC.
- Uptime Kuma checks services, and a host script reports to it every two minutes.

<!-- Architecture diagrams go here. -->

## Screenshots

### Virtualization
[![Core LXC containers](assets/screenshots/virtualization/containers.png)](assets/screenshots/virtualization/containers.png)

*The core containers and their resource limits. All are unprivileged.*

### Networking
[![DNS checks](assets/screenshots/networking/dns-checks.png)](assets/screenshots/networking/dns-checks.png)

*Pi-hole with Unbound, and a DNSSEC check on a signed domain.*

### Backup and recovery
[![Backup status](assets/screenshots/backup/backup-status.png)](assets/screenshots/backup/backup-status.png)

*Data drives, scheduled jobs, last results and the newest container archives.*

### FORGE
[![Forge storage](assets/screenshots/forge/container-storage.png)](assets/screenshots/forge/container-storage.png)

*The Git server's data sits on its own volume that is included in backups.*

[See all screenshots](docs/screenshots.md)

## Documentation
[Infrastructure](docs/infrastructure.md) · [Networking](docs/networking.md) · [Security](docs/security-design.md) · [Monitoring](docs/monitoring.md) · [Backup and recovery](docs/backup-and-recovery.md) · [Containers](docs/containerization.md) · [Lab book and method](docs/documentation.md) · [Compose files](configs) · [Scripts](scripts) · [Changelog](CHANGELOG.md)

## Skills demonstrated
- Virtualization: Proxmox, unprivileged LXC, virtual machines, device passthrough
- Networking: DNS and DNSSEC, DHCP, reverse proxy, VPN, TLS certificates
- Backup and recovery: vzdump, restic, restore testing, hash verification
- Linux administration: systemd timers, storage mounts, permissions, troubleshooting
- Security: service separation, remote access, secrets handling, firewall rules

## Project history
| When | What changed |
|---|---|
| March 2026 | Fixed a DHCP pool problem and moved DHCP back to the router |
| April 2026 | Vaultwarden running with a local certificate |
| July 2026 | Audited the server and added monitoring and utility services |
| September 2026 | Moved the Git server into its own container (FORGE) |
| December 2026 | Replaced the failing system drive and rebuilt, separated the media stack and password manager, redid backups and monitoring, moved remote access to WireGuard, wrote the lab book |

## References
[Proxmox VE](https://pve.proxmox.com/wiki/Main_Page) · [Docker](https://docs.docker.com/compose/) · [Pi-hole](https://github.com/pi-hole/pi-hole) · [Unbound](https://github.com/NLnetLabs/unbound) · [WireGuard](https://www.wireguard.com/) · [Nginx Proxy Manager](https://github.com/NginxProxyManager/nginx-proxy-manager) · [Uptime Kuma](https://github.com/louislam/uptime-kuma) · [restic](https://restic.net/) · [Gitea](https://github.com/go-gitea/gitea) · [Jellyfin](https://github.com/jellyfin/jellyfin) · [SilverBullet](https://github.com/silverbulletmd/silverbullet)

Logos are trademarks of their owners. See [assets/logos](assets/logos).
