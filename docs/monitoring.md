# Monitoring

I wanted to know when something stopped working without checking every app by hand.

| Tool | What I use it for |
|---|---|
| Uptime Kuma | Is each service answering, and is the host check passing |
| Glances | Resource use |
| Dozzle | Container logs |
| Diun | New image versions |
| Scrutiny | Drive health |

A host script checks drives, free space, key containers, certificate expiry and backup age every two minutes.

Project write-up: [Infrastructure Monitoring](../projects/infrastructure-monitoring.md).
