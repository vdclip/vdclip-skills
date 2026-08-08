---
name: vdclip-video-editor
description: Plan, preview, edit, render, and publish videos through VDClip MCP. Use for video editing requests, timeline changes, captions, media, formats, rendering, or social publishing when a clear visual result and safe confirmation flow are required.
---

# VDClip Video Editor

Use semantic MCP operations to turn user intent into visible, reversible video edits. Keep original media intact. Persist only validated project data.

## Non-negotiable rules

- Use seconds at every MCP boundary. Never send `frame`, `frames`, `fps`, `durationInFrames`, or similar frame fields.
- Treat `EDITOR_FPS=30` as fixed internal behavior. Do not ask to change it.
- Get overlay IDs from `open_project` or `get_project_summary`. Never guess result, overlay, media, template, account, or post IDs.
- Send at most 20 operations per request. Preserve user intent and operation order.
- Preview destructive operations before applying. Destructive operations include `remove_overlay` and `remove_time_range`.
- Never reuse confirmation tokens. Never retry destructive writes after conflict, timeout, or uncertain completion.
- Publish or schedule only after explicit user approval of destination, copy, and time.
- Report warnings and no-op results. Do not claim a visible change when diff is empty.

## Workflow

### 1. Resolve context

1. Use `get_capabilities` when tool availability, plan limits, or scopes are unknown.
2. Find project with `list_clips` or create one with `create_editor_project`.
3. Call `open_project` for visual editor plus compact summary. Use `get_project_summary` when visual UI is not needed.
4. Match user references to summary overlay IDs. If two overlays plausibly match, ask user to choose.

### 2. Plan operations

Translate request into smallest semantic operation set. Read [operations.md](references/operations.md) when choosing parameters or composing multiple edits.

- Use one batch for dependent edits that must be atomic.
- Split unrelated large work into clear stages.
- Reuse `version.etag` as `base_version` when available.
- Use library tools before adding external media. Never invent a signed URL.

### 3. Preview

Call `preview_edits` before multi-step, ambiguous, or destructive changes. Show user:

- concise summary;
- added, removed, modified, and top-level diff;
- warnings;
- visual editor returned by MCP UI.

For destructive changes, wait for explicit approval. Keep returned `confirmation_token`, exact operations, result ID, and base version together. Any change invalidates token.

### 4. Apply

Call `apply_edits` with exact previewed request. Include `confirmation_token` for destructive operations.

Validate response:

- `status` is `success` or `warning`;
- `diff` matches intended result;
- warnings are explained;
- returned `version.etag` becomes next `base_version`;
- visual editor shows updated project.

If status is warning or diff is empty, stop and explain. Do not hide warning behind success language.

### 5. Render

Render only persisted confirmed state. Use `render_clip`, then poll `get_clip` with bounded backoff until terminal status. Stop polling on success, failure, cancellation, or server stop instruction. Return visual artifact or playable URL when available.

### 6. Publish

1. Call `list_social_accounts`.
2. Ask user to confirm account, caption, and publish time.
3. Use `publish_clip` with `is_scheduled=false` for immediate publish or with `is_scheduled=true` plus `scheduled_date` for one future clip. Use `schedule_clips_bulk` only for multiple clips.
4. Return post or schedule ID and current status. Never imply platform success before terminal confirmation.

## Recovery

Read [recovery.md](references/recovery.md) for exact retry behavior.

- Conflict: reopen project, restate changed context, create fresh preview, request approval again if destructive.
- Invalid or expired confirmation: create fresh preview. Never reconstruct token.
- Validation error: fix rejected field only. Do not weaken schema.
- Authentication or scope error: stop and ask user to reconnect or grant required scope.
- Unknown completion after write: read current project or job status before any retry.

## Response style

Lead with outcome. Name project and visible change. Include warning or blocker next. Offer no more than three concrete next actions.
