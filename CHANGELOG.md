# Changelog

All notable changes to this skill are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

The version tracks the *skill*, not the connector. A minor bump means the connector's
surface or the workflow guidance changed enough that an agent following the old skill would
get something wrong.

## [Unreleased]

### Added

- Cursor plugin manifest, so the skill and the connector install together there.
- VDClip logo in the Cursor and Codex plugins.

## [0.3.0] — 2026-12-30

Realigned the skill with the connector in production. The previous version listed tools that
left, missed the ones that arrived, and described posting without the preview.

### Changed

- **24 tools → 30.** No app lists all of them: each one sees the tools that work there and that
  the user allowed. The skill tells the agent to use what is in its tool list.
- Posting shows a preview first. `publish_post` and `schedule_clips_bulk` return it with a
  `confirmation_token`, and post only when the same call comes back with that token after the
  user approves. `publish_post` replaces `publish_clip`, which left the connector.
- Clips are edited only in the VDClip editor. There are no paused tools any more:
  `get_project_summary` says what is in a clip and returns `editor_url`.
- `recovery.md` covers the current error codes, and what to read before repeating each write.
- `host-setup.md` became `connection.md`: adding the connector, permissions, and why a tool may
  be missing.
- The README no longer says there is no API key. Hosts sign in over OAuth and need none; the
  server also accepts one, for scripts.
- The plugin manifests link to the current privacy policy and terms.

### Added

- LinkedIn and Threads, for six networks in all, plus stories, photos and text-only posts.
- `references/files.md` — bringing in the user's own photo or video, with the tool for each app.
- `references/create-media.md` — images, video and audio from a prompt, where the connector
  offers it.
- `references/analytics.md` — `get_social_analytics` and `list_social_posts`.
- `prompts/files-and-media.md`.

### Removed

- Guidance for the paused editing tools and for opening the editor inside the chat. Both left the
  connector.

## [0.2.0] — 2026-08-13

Realigned the skill with the connector's real surface. The previous version described the
pre-2026-07 connector and would have led an agent to call tools that no longer exist.

### Changed

- **31 tools and 29 `apply_edits` operations → 24 advertised tools.** The connector's
  registry holds 27 names and filters the paused ones out of `tools/list`.
- `get_project` opens the visual editor widget; `get_project_status` polls a running job.
  They are distinct tools and the router now treats them that way.
- `recovery.md` is rewritten around the stable error codes the connector returns
  (`insufficient_credits`, `plan_gated`, `quota_exceeded`, `feature_paused`, …) instead of
  the old preview/confirmation-token taxonomy.
- Editor projects bill at render time; clipping and captions results are charged at
  creation, so re-rendering them is free. The skill quotes accordingly.

### Added

- `references/transcript.md` — reading what a clip says and when, via `get_transcript`.
- `references/rendering.md` — `render_clip` → `get_clip` → `download_url`, including the
  `method: "browser"` upload handshake.
- The credit-free `type: "editor"` branch of `create_project`.
- `.agents/plugins/marketplace.json`, so Codex can resolve this repo as a plugin
  marketplace. The `.codex-plugin/plugin.json` manifest was already here, but without the
  marketplace file `codex plugin marketplace add` had nothing to read.
- `scripts/validate.sh` and a CI workflow: frontmatter check, relative-link resolution, and
  a `build.sh` smoke test that asserts `vdclip/SKILL.md` sits at the zip root.
- A release workflow that attaches `vdclip.zip` to a tag, since `dist/` is gitignored and a
  clone otherwise has no bundle to upload.
- `assets/banner.jpg` and a matching social preview.
- Issue forms and a pull-request template, both built around the one question that matters
  here: was the claim verified against the connector.
- `AGENTS.md`, mapping the repo and pinning the connector facts that drift.

### Removed

- `references/operations.md`. The 29 `apply_edits` operations are unreachable while chat
  editing is paused.
- `references/media.md`. `search_library`, `import_media`, `request_upload_url` and
  `confirm_asset` left the connector's registry.
- Brand-kit guidance, for the same reason.
- `CODEOWNERS`. With a single maintainer, no org teams and no branch protection, it only
  auto-assigned a reviewer that watching the repo already covers. It earns its place again
  the day review is actually enforced.

### Deprecated

- Chat-driven editing. `apply_edits`, `save_project` and `compose_scenes` refuse with
  `feature_paused` and a link to the full editor. The skill hands the link over instead of
  retrying or looking for a substitute tool.

## [0.1.0] — 2026-08-08

Initial release: three skills merged into one uploadable `vdclip` skill, with per-workflow
prompts and Claude Code / Codex plugin manifests.
