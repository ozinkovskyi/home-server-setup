# What I tried and removed

A homelab grows by adding services. Worth tracking what you've removed and why — keeps the next decision better-informed.

## Removed: Plex

Replaced with Jellyfin. Reasons:
- Plex's account-linkage requirement felt like a privacy issue on a home server
- Jellyfin works fully offline; Plex needs to phone home for some features
- Jellyfin's mobile apps are less polished but good enough

Trade-off: Plex's "shared with friends" feature is nicer than Jellyfin's. Don't miss it enough to switch back.

## Removed: Nextcloud

Tried for 6 months. Ran into:
- Sync conflicts more often than the existing alternatives (Dropbox replacement is harder than it looks)
- WebDAV performance was bad on mobile
- Resource usage too high for the value I got

Replaced with: a combination of Immich (photos) + Paperless (documents) + Syncthing (general file sync between devices). Each does one thing well.

## Removed: Pi-hole

Replaced with AdGuard Home. Reasons:
- AdGuard's web UI is friendlier
- Faster setup
- Built-in upstream encrypted DNS (DoH/DoT)

Trade-off: Pi-hole has slightly more community tooling. Didn't notice the absence.

## Removed: GitLab

Tried self-hosted GitLab as a "fewer cloud accounts" experiment. Removed after 3 months:
- Resource-hungry (used 8 GB of RAM idle)
- CI runners were a maintenance burden
- I push to public GitHub anyway

Replaced with: I just use GitHub. Self-hosting source control for one-person use was masochism.

## Removed: ELK stack (Elasticsearch + Logstash + Kibana)

Wanted "real" log analysis on the homelab. Removed because:
- Disk + memory cost was too high
- The volume of logs from 10 services doesn't justify that pipeline
- Loki + Grafana (which I already have) does 90% of what I needed

Replaced with: Loki for log aggregation, Grafana for browsing. Disk usage went from ~50GB/month to ~5GB/month.

## What I'd do differently

Run new services in "tryout" docker-compose for 2 weeks before adding them to the main stack. Avoid the trap of "I'll just leave it running, maybe I'll find a use". Three years of small additions = bloat.
