# WireGuard Remote Access

## What I wanted
Use my services away from home without putting them on the internet.

## The problem
I had previously exposed my media services publicly, which was more internet exposure than I needed.

## How I approached it
Move them behind WireGuard.

## What I did
- WireGuard in its own unprivileged container, with a separate peer for each device (four configured).
- A dynamic DNS name that updates every five minutes, so the VPN still finds home when the address changes.
- A media name that only works on the LAN or over WireGuard.

## Result
Public access to the media server and request app was removed. I've tested it from outside once, playing media in a browser over a phone hotspot with WireGuard on.
