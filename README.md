# VDClip Skills

Official agent skill for the **VDClip MCP connector**. It teaches your agent how to turn a
long video into clips, read them, render an MP4, and publish — with the credit cost quoted
up front and explicit confirmation before anything is spent or posted.

It covers the connector's advertised surface: **24 tools**.

MCP endpoint: `https://mcp.vdclip.com/mcp`

One skill, `vdclip`. Detail lives in `references/`, which the agent loads only when a task
needs it.

Ready-made prompts live in [`prompts/`](prompts/).

> **Chat-driven editing is paused.** The connector can open a clip in the visual editor and
> read its project and transcript, but `apply_edits`, `save_project` and `compose_scenes`
> are not advertised. Edits happen at `https://editor.vdclip.com/edit/<result_id>`.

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
    ├── project-options.md      # every create_project enum, incl. type=editor
    ├── transcript.md           # get_transcript: what is said, and when
    ├── editing.md              # inspect the project, hand off to the editor
    ├── rendering.md            # render_clip → get_clip → download_url
    ├── publishing.md           # accounts → confirm → publish/schedule → calendar
    ├── scheduling.md           # bulk distribution rules and limits
    ├── recovery.md             # error taxonomy and safe retry behaviour
    └── host-setup.md           # per-host install notes
prompts/                        # copy-paste prompts per workflow
```

## Upload as a zip

`dist/vdclip.zip` (built by `./build.sh`) is the uploadable bundle: a single `vdclip/`
folder with `SKILL.md` at its root, as the [Agent Skills
spec](https://agentskills.io/specification) requires.

## Requirements

An active VDClip account with the MCP connector authorized. Some features (render quality
tiers, scheduling) are plan-gated — the skill checks `get_capabilities` before promising
them.

## License

MIT — see [LICENSE](LICENSE).
