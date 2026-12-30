# Security

- Services are split across containers by job, so a problem in one stays smaller. The core containers are unprivileged.
- The media stack is not published to the internet. Remote access goes through WireGuard.
- The torrent client can only run through the VPN container. A check every 30 seconds stops it if the tunnel isn't healthy.
- Docker management goes through a socket proxy, and a firewall rule limits who can reach it.
- Vaultwarden has registration closed.
- The account that pulls backups to my PC is key only, LAN only and read only.

## Things I fixed
- Vaultwarden registration was still open even though the Compose file said closed, because a saved config file overrode it.
- I had Jellyfin and the request app public for a few days. Then I took public access down and moved to VPN-only access.
