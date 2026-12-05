# Cryogenized Cloud Infrastructure

GitHub-first, provider-portable infrastructure for a private cloud browser and an independent CPU-only LLM laboratory.

## Status
Foundation committed; Oracle provisioning, ARM64 runtime tests, OAuth gateway integration and live service acceptance are still pending. No cloud resources are created automatically.

## First deployment
1. Follow [Oracle provisioning](infrastructure/oracle/README.md).
2. SSH into the VM and run [the bootstrap and deployment procedure](docs/deployment.md).
3. Test the browser before enabling the optional Hermes model.
4. Follow [gateway integration](docs/gateway.md) before enabling remote MCP access.

Services bind to loopback only by default. No browser profiles, private transcripts, model weights, keys, backups or tenancy identifiers belong in Git. The repository was public when initialized.

The browser uses Microsoft's Playwright MCP as the initial backend; the existing Cloudflare MCP remains intact. Hermes 3 8B is the initial inference baseline, not a custom roleplay fine-tune.
