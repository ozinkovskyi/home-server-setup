# home-server-setup

My homelab. Single mini-PC running Ubuntu, ~15 services in docker-compose, exposed via Tailscale (no public ports).

## What runs here

| Service | Purpose | URL |
|---|---|---|
| Vaultwarden | Password manager (Bitwarden-compatible) | `vault.tailnet` |
| Immich | Photo backup + library | `photos.tailnet` |
| Jellyfin | Media server | `media.tailnet` |
| Paperless-ngx | Document archive | `docs.tailnet` |
| Home Assistant | Smart home control | `ha.tailnet` |
| AdGuard Home | DNS-level ad blocking | `dns.tailnet` |
| Grafana + Prometheus | Server monitoring | `grafana.tailnet` |
| Watchtower | Auto-update containers | (background) |
| Restic + rclone | Backup to B2 | (background, cron) |

## Hardware

- Mini-PC: Beelink SER5, 32GB RAM, 1TB SSD
- Network: 1Gbps fiber, Unifi UDM-SE router
- Power: ~12W idle, ~25W under load. ~$3/mo electricity.

## Docs

- [Initial setup](./docs/initial-setup.md)
- [Backup strategy](./docs/backup.md)
- [What I tried and removed](./docs/tried-and-removed.md)
- [What I'd do differently if starting over](./docs/lessons.md)
