# Remote MCP gateway integration (pending)

The official Playwright MCP backend is a first-stage implementation, not a drop-in match for every existing Cloudflare tool schema.

Keep the existing Cloudflare OAuth/authentication service and browser backend operational. Add a new authenticated routing option only after the VM's MCP endpoint passes acceptance. Use a secure tunnel or equivalent private authenticated transport; do not publish unauthenticated MCP or CDP endpoints. Restrict gateway access to the authorized account and verify rejection of unauthenticated requests.

Map existing navigation, snapshot, selector-based interaction, tab selection, screenshot and upload contracts explicitly. Maintain the existing tool interface until clients are migrated. Verify session handling and profile persistence across requests; avoid concurrent access to one profile by unrelated clients. No change to Cloudflare production is made by this repository.

The LLM API remains separate and private. No access to production workplace data or executable tools is included in the initial experiment.
