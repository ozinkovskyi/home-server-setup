#!/usr/bin/env bash
# Restore from latest restic snapshot. Use case: bare-metal recovery.
# Usage: ./scripts/restore.sh [snapshot-id|latest]
set -euo pipefail

source /etc/homelab/backup.env

SNAPSHOT="${1:-latest}"
RESTORE_DIR="/tmp/homelab-restore"

mkdir -p "$RESTORE_DIR"

restic restore "$SNAPSHOT" --target "$RESTORE_DIR"

echo "files restored under $RESTORE_DIR"
echo "next steps:"
echo "  1. inspect the restored tree"
echo "  2. stop all docker services: docker compose down"
echo "  3. copy restored data/ to ~/homelab/data/"
echo "  4. restore postgres dumps: docker compose up immich-db -d && pg_restore from /tmp/immich-db.sql"
echo "  5. start everything: docker compose up -d"
