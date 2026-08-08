# VDClip Skills

Official agent skills for the **VDClip MCP connector**. They teach your agent how to turn
a long video into clips, edit them, render, and publish — with cost quoted up front,
visual previews, and explicit confirmation before anything destructive or public.

Together they cover the connector's full surface: **31 tools and all 29 `apply_edits`
operations**.

MCP endpoint: `https://mcp.vdclip.com/mcp`

## Skills

| Skill | Use for |
| --- | --- |
| `vdclip-create-clips` | Clip or caption a video with AI, credits, project status |
| `vdclip-video-editor` | Timeline, captions, media, brand kit, render |
| `vdclip-publish` | Social posting, bulk scheduling, calendar, share links |

Ready-made prompts live in [`prompts/`](prompts/).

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
skills/
├── vdclip-create-clips/
│   ├── SKILL.md                # account → estimate → create → poll → clips
│   └── references/project-options.md   # every create_project enum
├── vdclip-video-editor/
│   ├── SKILL.md                # resolve → plan → preview → apply → save → render
│   ├── references/
│   │   ├── operations.md       # all 29 apply_edits operations
│   │   ├── media.md            # search / import / upload, add_music params
│   │   ├── recovery.md         # conflict, expired token, retry behavior
│   │   └── host-setup.md       # per-host install notes
│   └── agents/openai.yaml
└── vdclip-publish/
    ├── SKILL.md                # accounts → confirm → publish/schedule → calendar
    └── references/scheduling.md        # bulk distribution rules and limits
prompts/                        # copy-paste prompts per workflow
```

## Requirements

An active VDClip account with the MCP connector authorized. Some features (render
quality tiers, brand kit, scheduling) are plan-gated — the skill checks
`get_capabilities` before promising them.

## License

MIT — see [LICENSE](LICENSE).
