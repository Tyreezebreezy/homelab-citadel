# DNS & Reverse Proxy Infrastructure

## What I wanted
Filtered DNS for my devices, and services I can open by name.

## The problem
Without local names, every app is an address and a port number.

## How I approached it
Pi-hole for filtering and local records, Unbound beside it for recursive resolution, and one reverse proxy for routing.

## What I did
- Pi-hole points local names at Nginx Proxy Manager, which forwards each one to the right container and port.
- Unbound listens locally on port 5335 as Pi-hole's upstream. A public resolver is listed as a second upstream.
- Services that need real HTTPS, like the password manager, use a dynamic DNS name with a Let's Encrypt certificate.
- Moved DHCP back to the router after randomized MAC addresses filled Pi-hole's pool with over 100 dead leases and Wi-Fi devices stopped getting addresses.

[![DNS checks](../assets/screenshots/networking/dns-checks.png)](../assets/screenshots/networking/dns-checks.png)

*Both DNS services, the upstream list, and a DNSSEC check on a signed domain that returns the `ad` flag.*

[![Proxy hosts](../assets/screenshots/networking/reverse-proxy.png)](../assets/screenshots/networking/reverse-proxy.png)

*Name-based routing in Nginx Proxy Manager. "Public" in this view means no access list is attached to the host. It doesn't mean the host is published to the internet.*

## Result
Services open by name on my network, and Unbound validates DNSSEC (checked 2026-12-29).

The password manager was the hard one. Phones couldn't connect with the local name, because it only resolved through Pi-hole and the self-signed certificate was missing a SAN. Moving to a real certificate fixed the server side.

## What I learned
A certificate that a desktop browser will click through isn't good enough for a mobile app.
