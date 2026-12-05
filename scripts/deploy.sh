#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
sudo docker compose config --quiet
sudo docker compose up -d --build playwright
sudo docker compose ps
echo "Playwright: http://127.0.0.1:8931/mcp (SSH tunnel only until gateway is integrated)"
