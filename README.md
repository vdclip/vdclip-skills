<p align="center">
  <img src="assets/banner.jpg" alt="VDClip Skills — the official agent skill for the VDClip MCP connector" width="100%">
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-1a1a1a"></a>
  <a href="CHANGELOG.md"><img alt="Version 0.2.0" src="https://img.shields.io/badge/version-0.2.0-FF6B00"></a>
  <a href="https://agentskills.io/specification"><img alt="Agent Skills spec" src="https://img.shields.io/badge/agent%20skills-spec-1a1a1a"></a>
</p>

# VDClip Skills

The official agent skill for the **VDClip MCP connector**. It teaches your agent to turn a
long video into short-form clips, read what a clip says and when, render an MP4, and
publish or schedule it — with the credit cost quoted up front and explicit approval before
anything is spent or posted.

One skill, `vdclip`, covering the connector's advertised surface: **24 tools**. Detail
lives in `references/`, which the agent loads only when a task needs it.

MCP endpoint: `https://mcp.vdclip.com/mcp`

> [!IMPORTANT]
> **Chat-driven editing is paused.** The connector opens a clip in the visual editor and
> reads its project and transcript, but `apply_edits`, `save_project` and `compose_scenes`
> are not advertised and refuse with `feature_paused`. Edits happen at
> `https://editor.vdclip.com/edit/<result_id>`.

## Install

The fastest path is to let your agent do it. Point it at this repository:

```
Install the VDClip skill from https://github.com/vdclip/vdclip-skills
```

Most agents can read the manifests here and wire up both the skill and the MCP server
themselves. If yours can't, install it by hand:

| Host | How |
| --- | --- |
| **Claude Code** | `/plugin marketplace add vdclip/vdclip-skills` then `/plugin install vdclip@vdclip-skills` |
| **Codex CLI / app** | `codex plugin marketplace add vdclip/vdclip-skills` then `codex plugin add vdclip@vdclip-skills`. Start a new session afterwards. |
| **Claude.ai / Cowork** | Run `./build.sh` and upload the resulting `dist/vdclip.zip` under Settings → Customize → Skills (Pro and above), then add the MCP server as a custom connector. Tagged releases carry the same zip as an asset. |
| **`npx skills` hosts** | `npx skills add vdclip/vdclip-skills` |
| **Anything with `.agents/skills`** | `git clone` this repo, then `ln -s "$PWD/vdclip-skills/skills/vdclip" ~/.agents/skills/vdclip` |

Hosts that install the skill on its own still need the MCP server. Add the entry from
[`.mcp.json`](.mcp.json):

```json
{
  "mcpServers": {
    "vdclip": { "type": "http", "url": "https://mcp.vdclip.com/mcp" }
  }
}
```

Per-host detail lives in [host-setup.md](skills/vdclip/references/host-setup.md).

## Prerequisites

An active VDClip account with the MCP connector authorized. That's it — **there is no API
key**. VDClip authenticates over OAuth, handled by your host on the first tool call, so
nothing secret ever lands in a file in this repo or yours.

Some features are plan-gated (render quality tiers, scheduling). The skill checks
`get_capabilities` before promising them rather than failing mid-task.

## What's in the box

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

Ready-made prompts live in [`prompts/`](prompts/) — one file per workflow, written to state
the goal and the constraints and let the agent pick the tools.

The skill is deliberately safety-first, because every job runs against a real account:

- Credit cost is quoted before `create_project` and before rendering an editor project.
- Destination, copy and time are confirmed before anything is published or scheduled.
- Ids are never invented — they only ever come from tool results.
- A write with an unknown outcome is re-read, never blind-retried, so nothing
  double-posts or double-charges.

## Develop

```bash
git clone https://github.com/vdclip/vdclip-skills
cd vdclip-skills
./build.sh          # → dist/vdclip.zip
./scripts/validate.sh
```

`build.sh` produces the uploadable bundle: a single `vdclip/` folder with `SKILL.md` at its
root, as the [Agent Skills spec](https://agentskills.io/specification) requires.
`scripts/validate.sh` checks the frontmatter, resolves every relative link in the skill, and
verifies the zip layout. CI runs the same script on every push.

The banner is generated, not hand-drawn — see [assets/README.md](assets/README.md).

## Contributing

Pull requests welcome. Keep `SKILL.md` short and route detail into `references/`: everything
in `SKILL.md` is loaded into the model's context on every activation, and everything in
`references/` is loaded only when a task reaches for it. Run `./scripts/validate.sh` before
opening a PR.

The bar for a change that touches behaviour is that you verified it against the connector,
not that it reads well — see [AGENTS.md](AGENTS.md) for the conventions and the connector
facts that tend to drift.

## License

MIT — see [LICENSE](LICENSE).
