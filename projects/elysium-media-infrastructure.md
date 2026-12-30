# ELYSIUM - Self-Hosted Media Infrastructure

A supporting project: mostly an exercise in service dependencies, storage and hardware access.

## What I wanted
Run my media server and the tools around it as one stack that starts correctly on its own.

## The problem
The apps depend on each other, on one big USB drive and on the VPN. Starting them in the wrong order, or without the drive, causes problems.

## How I approached it
Put the dependencies in the configuration instead of relying on memory.

## What I did
- Jellyfin, the library tools and the download client run in one [Compose stack](../configs/elysium-media-stack.yml).
- The download client shares the VPN container's network and waits for it to be healthy.
- A [Proxmox pre-start hook](../scripts/require-data-drive.sh) stops the container from starting without the data drive.
- Passed the Intel GPU through to the container for Quick Sync.
- App data is backed up daily with safe SQLite copies, staged on the SSD.

[![Quick Sync](../assets/screenshots/media/quick-sync.png)](../assets/screenshots/media/quick-sync.png)

*Hardware transcoding settings pointing at the render device.*

## Result
A real `h264_qsv` transcode of a 1080p file ran at about 3x real time. The stack came back unattended after a reboot. Transcoded playback in a client wasn't tested.

## What I learned
The USB disk was the bottleneck. The first media backup read from and wrote to that same drive and never finished, so I moved staging to the SSD.
