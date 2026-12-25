#!/usr/bin/env bash
set -euo pipefail

STORAGE_ROOT="/mnt/storage"

# Avoid creating directories on the system disk if storage is not mounted.
if ! mountpoint -q "$STORAGE_ROOT"; then
  echo "Erreur : $STORAGE_ROOT n'est pas un point de montage actif." >&2
  exit 1
fi

mkdir -p "$STORAGE_ROOT"/{\
nextcloud/data,nextcloud/postgres,\
gitea/data,gitea/postgres,\
code-server/config,code-server/projects,\
webtop/config,webtop/projects,\
adguard/work,adguard/conf,\
homarr,jenkins,cadvisor,grafana,kuma,node-exporter,prometheus,\
traefik,vaultwarden,backups,shared}

echo "Dossiers créés dans $STORAGE_ROOT."
