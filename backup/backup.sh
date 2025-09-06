#!/usr/bin/env bash
set -euo pipefail

# Charge .env
if [ -f ".env" ]; then
  set -a
  source .env
  set +a
fi

TS=$(date +%Y%m%d_%H%M%S)
OUTDIR=${BACKUP_DIR:-backup_out}
mkdir -p "$OUTDIR"

echo "[*] Dumping PostgreSQL databases..."
export PGPASSWORD="${POSTGRES_PASSWORD}"
docker compose exec -T pg pg_dump -U postgres -d tsumi_gov > "$OUTDIR/tsumi_gov_${TS}.sql"
docker compose exec -T pg pg_dump -U postgres -d tsumi_world > "$OUTDIR/tsumi_world_${TS}.sql"

gzip -f "$OUTDIR"/tsumi_*_${TS}.sql
echo "[+] Backups saved to $OUTDIR/*.sql.gz"