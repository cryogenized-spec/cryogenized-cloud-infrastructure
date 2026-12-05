#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
sudo docker compose --profile llm up -d ollama
for i in $(seq 1 60); do
  if curl -fsS http://127.0.0.1:11434/api/tags >/dev/null; then
    sudo docker compose exec -T ollama ollama pull hermes3:8b
    sudo docker compose exec -T ollama ollama list
    exit 0
  fi
  sleep 2
done
echo "Ollama did not become ready" >&2
exit 1
