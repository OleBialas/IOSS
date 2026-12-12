#!/usr/bin/env bash
# Starts the sandbox in a codespace. Runs at each start of the codespace.
# setup.py skips the seed steps when sandbox/.env exists.
set -euo pipefail

: "${FORGEJO_ROOT_URL:=https://${CODESPACE_NAME}-3000.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}/}"
export FORGEJO_ROOT_URL

cd "$(dirname "$0")/../sandbox"

# The Docker daemon of the docker-in-docker feature can start after this script.
for _ in $(seq 30); do
  docker info >/dev/null 2>&1 && break
  sleep 2
done

docker compose up -d
python3 setup.py

echo
echo "Forgejo: ${FORGEJO_ROOT_URL}tinystats/tinystats"
echo "Passwords: sandbox/.env"
