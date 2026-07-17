#!/usr/bin/env bash
# Deploy Duels to Genesi Club via the local FileZilla SFTP tunnel (127.0.0.1:2022).
# Credentials: set DUELS_SFTP_USER / DUELS_SFTP_PASS, or pass via sshpass env SSHPASS.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
JAR="${1:-$ROOT/dist/Duels-7.5-paper26.jar}"
HOST="${DUELS_SFTP_HOST:-127.0.0.1}"
PORT="${DUELS_SFTP_PORT:-2022}"
USER="${DUELS_SFTP_USER:-jangyga.7074bd1d}"

if [[ ! -f "$JAR" ]]; then
  echo "Missing jar: $JAR" >&2
  exit 1
fi

if [[ -z "${SSHPASS:-${DUELS_SFTP_PASS:-}}" ]]; then
  echo "Set DUELS_SFTP_PASS or SSHPASS (Club SFTP password from FileZilla)." >&2
  exit 1
fi
export SSHPASS="${SSHPASS:-$DUELS_SFTP_PASS}"

echo "==> Uploading $(basename "$JAR") to Club ($USER@$HOST:$PORT)"
sshpass -e sftp -o StrictHostKeyChecking=no -o PreferredAuthentications=password -o PubkeyAuthentication=no -P "$PORT" "$USER@$HOST" <<EOF
put $JAR plugins/Duels-7.5-paper26.jar
-rm plugins/Duels-3.6.4.jar
-rm plugins/Duels.jar
ls plugins/Duels*
EOF

if [[ "${2:-}" == "--restore-config" ]]; then
  echo "==> Restoring cleaned Realizedd config.yml"
  sshpass -e sftp -o StrictHostKeyChecking=no -o PreferredAuthentications=password -o PubkeyAuthentication=no -P "$PORT" "$USER@$HOST" <<EOF
put $ROOT/config-templates/config.yml plugins/Duels/config.yml
EOF
fi

echo "==> Done. Restart Club, then set up arenas/kits if arenas.json is empty."
