# Deployment and acceptance

On the provisioned ARM64 Ubuntu VM:
```sh
git clone https://github.com/cryogenized-spec/cryogenized-cloud-infrastructure.git
cd cryogenized-cloud-infrastructure
bash scripts/bootstrap.sh
bash scripts/deploy.sh
sudo docker compose logs --tail=100 playwright
```

From the administrator's computer, establish an SSH forward:
```sh
ssh -N -L 8931:127.0.0.1:8931 -L 11434:127.0.0.1:11434 ubuntu@VM_ADDRESS
```
Use an MCP client configured for http://127.0.0.1:8931/mcp. Initialize, list tools, navigate to a harmless test page, snapshot, open/select/close two tabs and confirm selected page and cookies persist across requests. Restart the service and verify browser profile persistence. Test unauthenticated external network access fails. Do not expose the unauthenticated endpoint.

After browser acceptance, enable the optional LLM:
```sh
bash scripts/start-llm.sh
python3 scripts/benchmark-llm.py
sudo docker stats --no-stream
```

The model uses local CPU inference, one loaded model, 4096-token context and no paid API. Test browser responsiveness during inference. Stop the LLM if memory pressure occurs: sudo docker compose --profile llm stop ollama.

SillyTavern is a subsequent optional UI integration, not installed by this initial stack. The first model is the standard Hermes 3 8B package. Container image tags and transitive npm dependencies need digest/lockfile pinning after ARM64 acceptance.

Before backups, stop the relevant service for consistent snapshots, encrypt the runtime data, store outside the repository and verify restoration. Do not use docker compose down -v unless intentionally deleting data.
