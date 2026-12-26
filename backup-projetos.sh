#!/usr/bin/env bash
set -Eeuo pipefail
BACKUP_DIR="$HOME/backups"
BACKUP_FILE="$BACKUP_DIR/backup-projetos-$(date +%Y%m%d-%H%M%S).tar.zst"

mkdir -p "$BACKUP_DIR"
echo "[INFO] Iniciando backup..."

echo "[INFO] Apagando diretórios e arquivos desnecessários..."
find $HOME/serpro -type d -name 'target' -prune -exec rm -rf {} +
find $HOME/serpro -type d -name 'node_modules' -prune -exec rm -rf {} +
find $HOME/serpro -type f -name '*.log' -delete
find $HOME/projetos -type d -name 'target' -prune -exec rm -rf {} +
find $HOME/projetos -type d -name 'node_modules' -prune -exec rm -rf {} +
find $HOME/projetos -type f -name '*.log' -delete
find $HOME/.local/opt -type f -name '*.log' -delete

echo "[INFO] Criando backup..."
tar \
  --create \
  --use-compress-program="zstd --ultra $1 -T0" \
  --file="$BACKUP_FILE" \
  --preserve-permissions \
  --acls \
  --xattrs \
  --sparse \
  --exclude="serpro/.webapps" \
  -C "$HOME" \
  .local/scripts \
  .local/opt \
  .local/share/applications \
  .local/share/DBeaverData/workspace6 \
  serpro \
  projetos

echo "[INFO] Verificando integridade..."
zstd -t "$BACKUP_FILE"

echo "[SUCCESS] Backup concluído:"
echo "$BACKUP_FILE"
