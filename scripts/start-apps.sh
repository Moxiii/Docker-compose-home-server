#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! mountpoint -q /mnt/storage; then
  echo "Erreur : /mnt/storage n'est pas monté." >&2
  exit 1
fi

start_script() {
  local dir="$1" script="$2"
  echo "Démarrage de $dir"
  (cd "$ROOT/$dir" && bash "$script")
}

start_compose() {
  local dir="$1"
  echo "Démarrage de $dir"
  (cd "$ROOT/$dir" && docker compose -f compose.yaml up -d)
}

start_script NextCloud nextcloud.sh
start_script code-server code.server.sh
start_script Homarr homarr.sh
start_script monitoring/Grafana grafana.sh

for dir in gitea Jenkins Webtop monitoring/cadvisor monitoring/node-exporter monitoring/Prometheus monitoring/Kuma; do
  start_compose "$dir"
done

echo "Démarrage des applications terminé."
