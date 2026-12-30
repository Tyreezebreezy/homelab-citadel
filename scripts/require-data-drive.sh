#!/bin/sh
mountpoint -q /mnt/8tb || { echo "/mnt/8tb not mounted" >&2; exit 1; }
