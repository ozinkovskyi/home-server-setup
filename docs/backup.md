# Backup strategy

## The rule

3 copies. 2 different storage media. 1 offsite.

For this homelab:
- Live data on the server's SSD
- Daily restic snapshot to a USB SSD plugged into the server (local backup, fast restore)
- Nightly push to Backblaze B2 (offsite — the building burning down is part of the threat model)

## What gets backed up

In order of "I'd cry if I lost it":

1. **Vaultwarden** — password manager. Catastrophic loss.
2. **Paperless documents** — tax records, scanned bills, etc. Years of work to recreate.
3. **Home Assistant config** — 2 years of automations + dashboards.
4. **Immich photos** — backups of phone photos; phone has originals but I want redundancy.

What does NOT get backed up:
- Jellyfin library — that's media files I have other copies of
- Container images — `docker pull` recreates these
- Logs

## Backup window

03:00 local time. Coincides with watchtower's 04:00 container restart, so anything that wouldn't survive a backup-time service blip is the same thing that wouldn't survive an update window.

## Restoration tested

I do a quarterly restore drill: spin up a VM, run `restore.sh`, verify Vaultwarden + Paperless work from the restored state. Backups you don't test are theater.

## Restoration time

- Vaultwarden alone: ~5 min
- Paperless: ~15 min (large media volume)
- Full stack: ~45 min

## Why restic + B2

- **Restic**: dedupe + encryption built in; pick a passphrase, never see plaintext in B2
- **B2**: $5/TB/month. My total is ~200GB. So ~$1/month. Hard to beat.
- Alternatives considered: AWS Glacier (cheap storage, expensive restore), Wasabi (more expensive than B2 at this scale), local NAS (no offsite)
