#!/usr/bin/env bash
set -Eeuo pipefail
BACKUP_DIR="$HOME/backups"
BACKUP_FILE="$BACKUP_DIR/timeshift-$(date +%Y%m%d-%H%M%S).tar.zst"

mkdir -p "$BACKUP_DIR"
echo "[INFO] Iniciando backup Timeshift..."

echo "[INFO] Criando backup Timeshift..."
sudo tar \
    --create \
    --acls \
    --xattrs \
    --xattrs-include="*" \
    --numeric-owner \
    --use-compress-program="zstd --ultra -22 -T0" \
    --file="$BACKUP_FILE" \
    -C / \
    timeshift

echo "[INFO] Verificando integridade do backup Timeshift..."
zstd -t "$BACKUP_FILE"
sudo chown "$USER":"$(id -gn)" "$BACKUP_FILE"

echo "[SUCCESS] Backup Timeshift concluído:"
echo "$BACKUP_FILE"
