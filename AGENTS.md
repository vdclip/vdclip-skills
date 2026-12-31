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
| `.cursor-plugin/` + `mcp.json` | Cursor plugin manifest, and the server entry under the name Cursor looks for. Keep it equal to `.mcp.json`. |
| `.mcp.json` | The MCP server entry hosts copy. |
| `assets/` | README banner, social preview, and the logo of the Cursor and Codex plugins. |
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
`packages/contracts/src/tools/index.ts` (names, inputs, enums) and
`apps/mcp-server/src/tools/index.ts` (what is registered, and where) in the `vdclip-mcp` repo,
on `main`.

- The registry holds **30** tool names. None is paused, and there is no list of paused tools
  to check any more.
- No host lists all 30. The import tools depend on the app, and `list_generation_models` and
  the `ai_*` types of `create_project` do not exist at the address for Claude's connector
  directory. Write for every host: "use the one in your tool list", never "ChatGPT does X"
  without saying what the others do.
- No tool edits a clip, and none opens the editor inside the chat. `get_project_summary` says
  what is in a clip and returns `editor_url`; `get_project_status` polls a running job. Do not
  use one where the other belongs.
- Files come in through `import_file`, `import_chat_file`, `import_local_file` and
  `upload_file`. There are no media-library or brand-kit tools.
- `publish_post` and `schedule_clips_bulk` return a preview and a `confirmation_token`, and so
  does `create_project` for `ai_*`. Clipping and captions charge on the first call, with no
  preview. `publish_clip`, the previous name of `publish_post`, left the connector.
- The networks are six: TikTok, Instagram, YouTube, Facebook, LinkedIn and Threads.
- Errors come as `errors[{ code, description }]`.
- Times are in **seconds**.
- The connector advertises only what the session's permissions grant, so a missing tool is
  usually a permission or the host, not a bug.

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
- No secrets, ever. Hosts sign in over OAuth; the server also accepts API keys, for scripts,
  and nothing here should ask anyone to paste one. API keys, access tokens, signed
  `download_url`s and real account or project ids must not land in a file here.
- `dist/` is gitignored. The zip comes from `build.sh` locally, or from the release workflow
  on a tag.
- The banner is generated, not hand-drawn, and its source lives in the `ImageGenerator` repo
  — see [assets/README.md](assets/README.md). The model renders only the background; all
  type is composited afterwards.
