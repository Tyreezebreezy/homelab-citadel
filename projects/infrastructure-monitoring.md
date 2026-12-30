# Infrastructure Monitoring

## What I wanted
Find out something stopped without opening every app.

## The problem
Services and scheduled jobs can fail quietly.

## How I approached it
Check two things: is each service answering, and is the host underneath it healthy.

## What I did
- Uptime Kuma checks each service.
- A host script runs every two minutes on a systemd timer and reports to an Uptime Kuma push monitor. It checks drive mounts and free space, key containers, certificate expiry, drive errors and backup age.
- Glances for a live view of resources and containers, and Scrutiny for drive health on a schedule.

[![Uptime Kuma](../assets/screenshots/monitoring/uptime-kuma.png)](../assets/screenshots/monitoring/uptime-kuma.png)

*One service monitor (Forge web) at capture time: check interval, response time and uptime. It shows this service only, not the whole server.*

[![Glances](../assets/screenshots/monitoring/glances.png)](../assets/screenshots/monitoring/glances.png)

*The container list in Glances, running in the utilities container.*

## Result
Both show up in Uptime Kuma, so there's one place to look.
