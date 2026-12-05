#!/usr/bin/env bash
set -euo pipefail
if [[ "$(uname -m)" != aarch64 ]]; then
  echo "Expected ARM64 OCI host; verify the instance shape." >&2; exit 1
fi
. /etc/os-release
if [[ "$ID" != ubuntu || "$VERSION_ID" != 24.04 ]]; then
  echo "This bootstrap targets Ubuntu 24.04." >&2; exit 1
fi
sudo apt-get update
sudo apt-get install -y ca-certificates curl git docker.io docker-compose-v2
sudo systemctl enable --now docker
sudo docker compose version
echo "Docker ready. Use sudo docker compose; Docker access is root-equivalent."
