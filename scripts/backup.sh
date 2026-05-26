#!/usr/bin/env bash
# Nightly backup: snapshot data/ + push to Backblaze B2 via restic.
# Run by cron at 03:00 local time. Logs to /var/log/homelab-backup.log
set -euo pipefail

# Env loads RESTIC_REPOSITORY (b2:bucket:path), RESTIC_PASSWORD, B2 creds.
source /etc/homelab/backup.env

REPO_ROOT="/home/me/homelab"
SOURCES=(
  "$REPO_ROOT/data/vaultwarden"
  "$REPO_ROOT/data/paperless/media"
  "$REPO_ROOT/data/paperless/data"
  "$REPO_ROOT/data/homeassistant"
  "$REPO_ROOT/data/immich/upload"
)

# Quiesce databases before snapshot.
docker compose -f "$REPO_ROOT/docker-compose.yml" exec -T immich-db \
  pg_dumpall -U postgres > /tmp/immich-db.sql
docker compose -f "$REPO_ROOT/docker-compose.yml" exec -T paperless-db \
  pg_dumpall -U postgres > /tmp/paperless-db.sql

# Run restic backup.
restic backup "${SOURCES[@]}" /tmp/immich-db.sql /tmp/paperless-db.sql \
  --tag nightly \
  --exclude '*.tmp'

# Apply retention policy: 7 daily, 4 weekly, 12 monthly.
restic forget \
  --keep-daily 7 \
  --keep-weekly 4 \
  --keep-monthly 12 \
  --prune

# Cleanup intermediate dumps.
rm /tmp/immich-db.sql /tmp/paperless-db.sql

echo "backup complete: $(date)"
