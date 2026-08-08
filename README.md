# VDClip Skills

Official agent skills for the **VDClip MCP connector**. They teach your agent how to turn
a long video into clips, edit them, render, and publish — with cost quoted up front,
visual previews, and explicit confirmation before anything destructive or public.

Together they cover the connector's full surface: **31 tools and all 29 `apply_edits`
operations**.

MCP endpoint: `https://mcp.vdclip.com/mcp`

One skill, `vdclip`, covering the whole connector. Detail lives in `references/`, which the
agent loads only when a task needs it.

Ready-made prompts live in [`prompts/`](prompts/).

## Install

**Claude Code**

```bash
/plugin marketplace add mateusneresrb/vdclip-skills
/plugin install vdclip@vdclip-skills
```

**Codex**

Install from the VDClip marketplace, or copy this directory into a configured plugin
marketplace. `.codex-plugin/plugin.json` loads `.mcp.json` and the skill automatically.

**Any other agent (`.agents/skills` discovery)**

```bash
git clone https://github.com/mateusneresrb/vdclip-skills
ln -s "$PWD/vdclip-skills/skills/vdclip" ~/.agents/skills/vdclip
```

Then add the MCP server from `.mcp.json` to your host config.

Authenticate on first tool call — VDClip uses OAuth. Never commit access tokens.

## Contents

```
skills/vdclip/
├── SKILL.md                    # rules + router; everything else loads on demand
├── agents/openai.yaml          # display name, description, default prompt
└── references/
    ├── create-clips.md         # account → estimate → create → poll → clips
    ├── project-options.md      # every create_project enum
    ├── editing.md              # resolve → preview → apply → save → render
    ├── operations.md           # all 29 apply_edits operations
    ├── media.md                # search / import / upload, add_music params
    ├── publishing.md           # accounts → confirm → publish/schedule → calendar
    ├── scheduling.md           # bulk distribution rules and limits
    ├── recovery.md             # conflict, expired token, retry behavior
    └── host-setup.md           # per-host install notes
prompts/                        # copy-paste prompts per workflow
```

## Upload as a zip

`dist/vdclip.zip` (built by `./build.sh`) is the uploadable bundle: a single `vdclip/`
folder with `SKILL.md` at its root, as the [Agent Skills
spec](https://agentskills.io/specification) requires.

## Requirements

An active VDClip account with the MCP connector authorized. Some features (render
quality tiers, brand kit, scheduling) are plan-gated — the skill checks
`get_capabilities` before promising them.

## License

MIT — see [LICENSE](LICENSE).
