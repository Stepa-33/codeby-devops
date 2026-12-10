#!/bin/bash
set -euo pipefail

DB=shopdb
BACKUP_DIR=/opt/mysql_backup
STORE=vagrant@192.168.56.32
STORE_DIR=/opt/store/mysql/
KEY=/root/.ssh/store_key
STAMP=$(date +%F_%H-%M)

mkdir -p "$BACKUP_DIR"
mysqldump --single-transaction --routines --triggers --events --databases "$DB" \
  | gzip > "$BACKUP_DIR/${DB}_${STAMP}.sql.gz"

find "$BACKUP_DIR" -name '*.sql.gz' -mtime +7 -delete

rsync -az --delete \
  -e "ssh -i $KEY -o BatchMode=yes -o StrictHostKeyChecking=accept-new" \
  "$BACKUP_DIR/" "$STORE:$STORE_DIR"

echo "$(date '+%F %T') backup ok: ${DB}_${STAMP}.sql.gz"
