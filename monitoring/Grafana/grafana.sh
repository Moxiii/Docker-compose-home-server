#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if [ ! -f .env ]; then
  echo "Création du fichier .env Grafana."
  (umask 077; printf 'GF_SECURITY_ADMIN_PASSWORD=%s\n' "$(openssl rand -hex 32)" > .env)
else
  echo ".env Grafana existant conservé."
fi

docker compose -f compose.yaml up -d
