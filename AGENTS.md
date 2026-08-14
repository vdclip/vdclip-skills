# vdclip-skills — map and conventions

Written in English, unlike the other VDClip repos, because this one is public and everything
it ships is English.

## What this repo is

One agent skill, `vdclip`, that teaches a model how to drive the **VDClip MCP connector** at
`https://mcp.vdclip.com/mcp`. There is no application code here — the deliverable is prose
that a model reads at runtime, plus the manifests that get it installed.

That changes what "correct" means. Every sentence in `skills/` is a claim about what the
connector does. A claim that sounds plausible and is wrong does not fail a test; it sends an
agent to spend a real user's credits on the wrong thing, or to post publicly. **Do not write
behaviour you have not verified against the connector.**

## Structure

| Path | Role |
| --- | --- |
| `skills/vdclip/SKILL.md` | Rules and router. Loaded into context on **every** activation. |
| `skills/vdclip/references/` | Detail. Loaded only when a task reaches for it. |
| `skills/vdclip/agents/openai.yaml` | Display name, description, default prompts. |
| `prompts/` | Copy-paste prompts for humans. Not read by the model. |
| `.claude-plugin/` | Claude Code plugin + marketplace manifests. |
| `.codex-plugin/` + `.agents/plugins/` | Codex plugin manifest + the marketplace file Codex resolves. |
| `.mcp.json` | The MCP server entry hosts copy. |
| `assets/` | README banner and social preview. |
| `scripts/validate.sh` | The repo gate. CI runs exactly this. |
| `build.sh` | Produces `dist/vdclip.zip`, the uploadable bundle. |

## The context budget

`SKILL.md` is loaded every single time the skill activates; `references/` is loaded on
demand. So anything in `SKILL.md` that is not a rule or a router line is a tax every user
pays for context they will not use. When a section grows past a few lines, move it into a
reference and leave one row in the router table pointing at it.

This is why the repo has one skill and not four: three skills with overlapping preambles cost
more context than one skill with a router.

## Connector facts that keep drifting

Check these before editing anything that names a tool. Source of truth is
`packages/contracts/src/tools/index.ts` and `apps/mcp-server/src/config/disabled-tools.ts`
in the `vdclip-mcp` repo, on `main`.

- The registry holds **27** tool names. Three are paused — `apply_edits`, `save_project`,
  `compose_scenes` — and the server filters them out of `tools/list`, so **24 are
  advertised**. Paused calls refuse with `feature_paused` and a link to the editor.
- `get_project` opens the visual editor widget. `get_project_status` polls a running job.
  Different tools, different domains. Do not use one where the other belongs.
- The media tools (`search_library`, `import_media`, `request_upload_url`, `confirm_asset`)
  and the brand-kit tools left the registry in 2026-07. Do not reintroduce them.
- Everything is in **seconds**. Never put `frame`, `frames`, `fps` or `durationInFrames`
  into project data.
- The connector advertises only what the session's OAuth scopes grant, so a missing tool is
  usually a scope, not a bug.

There is no automated check for any of this: `@vdclip/mcp-contracts` is private and
unpublished, so a public repo cannot diff itself against it. Drift is caught by reading.

## Validating

```bash
./scripts/validate.sh   # frontmatter, every relative link, and the zip layout
./build.sh              # → dist/vdclip.zip
```

`validate.sh` is the whole gate and CI runs the same script. It checks what can actually
break; it cannot check whether a sentence is true.

## House rules

- Do not commit, push, tag, or publish a release without being asked.
- No secrets, ever: VDClip is OAuth and has no API key. Access tokens, signed `download_url`s
  and real account or project ids must not land in a file here.
- `dist/` is gitignored. The zip comes from `build.sh` locally, or from the release workflow
  on a tag.
- The banner is generated, not hand-drawn, and its source lives in the `ImageGenerator` repo
  — see [assets/README.md](assets/README.md). The model renders only the background; all
  type is composited afterwards.
