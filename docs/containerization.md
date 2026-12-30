# Containerization

LXC containers split the server by job. Docker Compose runs the apps inside them.

- Each stack keeps its Compose file and data together, so I know where to look.
- Important apps are pinned to a version. Others follow `latest`, and Diun tells me when there's a new image.
- Services that depend on something wait for it. The torrent client waits for a healthy VPN container.
- Old services in a shared Compose file got a `retired` profile, so a plain `docker compose up` can't bring them back.

Compose files: [configs](../configs).
