<p align="center">
  <img src="assets/banner.jpg" alt="VDClip Skills — the official agent skill for the VDClip MCP connector" width="100%">
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-1a1a1a"></a>
  <a href="CHANGELOG.md"><img alt="Version 0.3.0" src="https://img.shields.io/badge/version-0.3.0-FF6B00"></a>
  <a href="https://agentskills.io/specification"><img alt="Agent Skills spec" src="https://img.shields.io/badge/agent%20skills-spec-1a1a1a"></a>
</p>

# VDClip Skills

The official agent skill for the **VDClip MCP connector**. It teaches your agent to turn a
long video into short-form clips, read what a clip says and when, export an MP4, and post or
schedule it to TikTok, Instagram, YouTube, Facebook, LinkedIn and Threads — with the credit
cost quoted up front and explicit approval before anything is spent or posted. It also covers
bringing in your own photos and videos, creating images, video and audio from a prompt, and
reading how your accounts are doing.

One skill, `vdclip`, for a connector with **30 tools**. No app lists all of them: each one sees
the tools that work there and that you allowed when connecting. Detail lives in `references/`,
which the agent loads only when a task needs it.

MCP endpoint: `https://mcp.vdclip.com/mcp`

> [!IMPORTANT]
> **Clips are edited in the VDClip editor, not in the chat.** No tool changes captions, music,
> crop or timing. The agent can tell you what is in a clip and what it says, and gives you the
> link that opens it in the editor.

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
| **Cursor** | `git clone https://github.com/vdclip/vdclip-skills ~/.cursor/plugins/local/vdclip`, run **Developer: Reload Window**, then sign in to VDClip when Cursor asks. |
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

What to check when the tools do not show up: [connection.md](skills/vdclip/references/connection.md).

## Prerequisites

An active VDClip account with the MCP connector authorized. That's it — **you don't need an API
key**. Your host signs you in over OAuth, so nothing secret lands in a file in this repo or
yours. Publishing is a separate permission on the sign-in screen, off until you turn it on.

The server also accepts a VDClip API key, meant for scripts that run without a person signing
in. Treat it like a password: never paste it into a chat, a prompt or a file you commit.

Some features depend on your plan, such as analytics, scheduling many clips at once, some clip
lengths and some AI models. When the connector refuses one, the skill says so and stops.

## What's in the box

```
skills/vdclip/
├── SKILL.md                    # rules + router; everything else loads on demand
├── agents/openai.yaml          # display name, description, default prompt
└── references/
    ├── create-clips.md         # estimate → create → poll → clips
    ├── project-options.md      # every option for clipping, captions and editor
    ├── files.md                # bring in the user's own photo or video, per app
    ├── create-media.md         # images, video and audio from a prompt
    ├── transcript.md           # get_transcript: what is said, and when
    ├── editing.md              # what is in a clip, and the link to the editor
    ├── rendering.md            # render_clip → get_clip → download_url
    ├── publishing.md           # accounts → preview → approval → post → calendar
    ├── scheduling.md           # many clips at once: rules and limits
    ├── analytics.md            # how accounts and posts are doing
    ├── recovery.md             # error codes and safe retry behaviour
    └── connection.md           # adding the connector, permissions, missing tools
prompts/                        # copy-paste prompts per workflow
```

Ready-made prompts live in [`prompts/`](prompts/) — one file per workflow, written to state
the goal and the constraints and let the agent pick the tools.

The skill is deliberately safety-first, because every job runs against a real account:

- Credit cost is quoted before anything that spends credits: clipping, captions, AI media, and
  exporting an editor project.
- You see the accounts, the text and the time before any post, and it goes out only after you
  approve it.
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
