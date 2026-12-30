# FORGE - Self-Hosted Git Infrastructure

## What I wanted
Run my private Git server (Gitea) on its own, with storage that survives rebuilds.

## The problem
Gitea used to be one service in a shared Docker stack, next to unrelated apps.

## How I approached it
Give it its own container and keep repositories and the database on a separate volume on the SSD, away from the system drive.

## What I did
- Moved Gitea into its own unprivileged container, CT113, on 2026-09-19, with a pinned image ([Compose file](../configs/gitea.yml)).
- Put the data on its own mount point (`/srv/forge`) that is included in `vzdump`.
- Gave it a separate daily backup job to a different drive.
- Marked the old service definition `retired` so it can't start by accident.

[![Forge container storage](../assets/screenshots/forge/container-storage.png)](../assets/screenshots/forge/container-storage.png)

*CT113 resources: a small root disk and a separate 100 GB data volume with `backup=1`.*

## Result
When the system drive failed, the Git data wasn't on it. I reattached the existing volumes and all 15 repositories passed `git fsck`. A push from a client wasn't part of that test.

## What I learned
Keeping data on a different drive from the operating system made this the easiest service to bring back.
