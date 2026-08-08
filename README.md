# VDClip Skills

Official agent skill for the **VDClip MCP connector**. Teaches your coding agent how to
plan, preview, edit, render, and publish VDClip videos safely — visual previews first,
explicit confirmation before anything destructive.

MCP endpoint: `https://mcp.vdclip.com/mcp`

## Install

**Claude Code**

```bash
/plugin marketplace add mateusneresrb/vdclip-skills
/plugin install vdclip-video-editor@vdclip-skills
```

**Codex**

Install from the VDClip marketplace, or copy this directory into a configured plugin
marketplace. `.codex-plugin/plugin.json` loads `.mcp.json` and the skill automatically.

**Any other agent (`.agents/skills` discovery)**

```bash
git clone https://github.com/mateusneresrb/vdclip-skills
ln -s "$PWD/vdclip-skills/skills/vdclip-video-editor" ~/.agents/skills/vdclip-video-editor
```

Then add the MCP server from `.mcp.json` to your host config.

Authenticate on first tool call — VDClip uses OAuth. Never commit access tokens.

## Contents

```
skills/vdclip-video-editor/
├── SKILL.md                    # workflow: resolve → plan → preview → apply → render → publish
├── references/
│   ├── operations.md           # apply_edits operation vocabulary and parameters
│   ├── recovery.md             # conflict, expired token, and retry behavior
│   └── host-setup.md           # per-host install notes
└── agents/openai.yaml          # display name, description, default prompt
```

## Requirements

An active VDClip account with the MCP connector authorized. Some features (render
quality tiers, brand kit, scheduling) are plan-gated — the skill checks
`get_capabilities` before promising them.

## License

MIT — see [LICENSE](LICENSE).
