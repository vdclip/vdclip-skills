# Host setup

Production MCP endpoint: `https://mcp.vdclip.com/mcp`

Authentication is OAuth, handled by the host on the first tool call. Never store access
tokens in repository files — use the host's credential store.

## Claude Code

```bash
/plugin marketplace add mateusneresrb/vdclip-skills
/plugin install vdclip@vdclip-skills
```

The plugin ships `.claude-plugin/plugin.json`, `.mcp.json` and the skill. Authenticate when
the MCP server requests OAuth.

## Codex

Install the plugin from the VDClip marketplace, or copy this directory into a configured
plugin marketplace. `.codex-plugin/plugin.json` loads `.mcp.json` and the skill
automatically.

## Any other agent (`.agents/skills` discovery)

```bash
git clone https://github.com/mateusneresrb/vdclip-skills
ln -s "$PWD/vdclip-skills/skills/vdclip" ~/.agents/skills/vdclip
```

Then add the MCP server from `.mcp.json` to the host config:

```json
{
  "mcpServers": {
    "vdclip": { "type": "http", "url": "https://mcp.vdclip.com/mcp" }
  }
}
```
