#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

echo "[1/5] Préparation du stockage..."
sudo bash "$ROOT/scripts/create-storage-dirs.sh"

echo "[2/5] Mise à jour du système..."
bash "$ROOT/scripts/update.sh"

echo "[3/5] Installation de Docker..."
bash "$ROOT/scripts/docker.sh"

echo "[4/5] Création des réseaux Docker..."
bash "$ROOT/scripts/network.sh"

echo "[5/5] Démarrage des applications..."
bash "$ROOT/scripts/start-apps.sh"

echo "Installation terminée."
