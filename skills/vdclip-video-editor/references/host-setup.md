# Host setup

Production MCP endpoint: `https://mcp.vdclip.com/mcp`

## Codex

Install plugin from VDClip marketplace or copy plugin directory into a configured plugin marketplace. Plugin manifest loads `.mcp.json` and skill automatically. Authenticate on first MCP use.

## Claude Code

Add marketplace containing `.claude-plugin/marketplace.json`, install `vdclip-video-editor`, then authenticate when MCP server requests OAuth. Plugin includes `.claude-plugin/plugin.json`, `.mcp.json`, and skill.

## OpenCode

Copy `opencode.json.example` MCP entry into project or global `opencode.json`. Symlink `skills/vdclip-video-editor` into `.agents/skills/vdclip-video-editor`. Authenticate through host OAuth flow.

Do not store access tokens in repository files. Use host credential store and VDClip OAuth scopes.
