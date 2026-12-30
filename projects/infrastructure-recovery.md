# Infrastructure Recovery & Backup System

## What I wanted
Get the server onto a healthy drive without losing data, then make the backups something I can check.

## The problem
The NVMe drive the whole server booted from was throwing read errors. All of them landed in one container's disk, and its backups had been failing because some files could no longer be read.

## How I approached it
Look before touching anything. I checked what lived on the failing drive and what didn't, verified the existing backup archives, and test restored the containers I cared about most onto the healthy SSD before pulling anything.

## What I did
- Stopped the failing backup job from hammering the bad area and protected the older good archives.
- Test restored the Git and password manager containers and booted them isolated. All 15 repositories passed `git fsck`.
- Installed Proxmox fresh on a new NVMe drive and reconnected the untouched SSD and 8 TB disk.
- Restored or rebuilt each guest, then rebuilt backups, monitoring and startup order.
- Added mount protection so a missing drive can't cause writes to the system disk.
- Set up a weekly pull of the backups to my PC over key-only, read-only SFTP, with SHA-256 verification ([script](../scripts/pull-backups.ps1)).

## Result
I got the server back without formatting a single data drive. After a full reboot the services came up on their own, and the VPN check confirmed the torrent client was still going through the tunnel.

The password manager started with a fresh database. The old one was kept, not restored. Most day-to-day restore procedures are written down but haven't been tested.

[![Backup jobs](../assets/screenshots/backup/backup-jobs.png)](../assets/screenshots/backup/backup-jobs.png)

*Scheduled Proxmox backup jobs, split across two drives with their own retention.*

[![Backup status](../assets/screenshots/backup/backup-status.png)](../assets/screenshots/backup/backup-status.png)

*Data drives, enabled timers, last job results and the newest container archives (read-only check, 2026-12-29).*

## What I learned
A backup job that fails quietly is a problem. A restored container also came back unreadable once because my shell had a restrictive `umask` during `pct restore`.

The first scheduled media backup after the rebuild failed because `rsync` returned code 24 when files disappeared mid copy. The script now allows for that.
