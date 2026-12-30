# Backup and recovery

| What | When | Where |
|---|---|---|
| Core containers (vzdump) | Daily | SSD, 7 daily and 4 weekly |
| Git container (vzdump) | Daily | 8 TB disk, 7 daily and 4 weekly |
| Media container (vzdump) | Weekly | SSD, last 3 |
| On-demand guests (vzdump) | Weekly | 8 TB disk, last 2 |
| Host and app configs (restic) | Daily | 8 TB disk, copied to the SSD |
| Media app data (restic) | Daily | SSD, with consistent SQLite copies |
| Copy to my PC | Weekly | Verified with SHA-256 |

## Not covered
- The photo library and its container. That's a choice for now.
- The media files themselves.

## What's been tested
- Before replacing the failing system drive, I test restored the Git and password manager containers and booted them isolated.
- The rebuild restored guests from those archives.
- The first full copy to my PC verified every file.

Most day-to-day restore, update and rollback procedures are written down but haven't been tested.

Project write-up: [Infrastructure Recovery & Backup System](../projects/infrastructure-recovery.md).
