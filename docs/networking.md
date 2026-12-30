# Networking

## DNS
Pi-hole handles filtering and local names. Unbound runs next to it as a recursive resolver, with a public resolver as a second upstream.

The router hands out itself as DNS, so devices only use Pi-hole when they're set to. My PC lists Pi-hole first and the router second. That keeps the internet working if Pi-hole is down, but it also means lookups can skip the filtering.

## Local names and reverse proxy
Pi-hole points local service names at Nginx Proxy Manager, which forwards each one to the right container and port.

## Remote access
WireGuard runs in its own container. A dynamic DNS name follows my home address, and each device has its own peer.

## DHCP
I tried running DHCP on Pi-hole. Randomized MAC addresses filled the pool with over 100 dead leases and Wi-Fi devices stopped getting addresses, so I moved DHCP back to the router.

Project write-ups: [DNS & Reverse Proxy](../projects/dns-and-reverse-proxy.md) and [WireGuard Remote Access](../projects/wireguard-remote-access.md).
