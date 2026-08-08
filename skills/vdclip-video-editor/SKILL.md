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
- Get media through `search_library`, `import_media`, or the upload pair before adding it.
  Never invent a signed URL. See [media.md](references/media.md).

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

### 5. Persist

`apply_edits` does **not** always write. When the widget passes its in-session `project`,
the result comes back unpersisted and the edit is lost unless it is flushed.

Call `save_project({ result_id, project, base_version })` to persist the full project.
Pass the latest `version.etag` as `base_version`; a stale value fails with `conflict`
instead of clobbering a concurrent write. Coalesce many edits into one save — this is a
debounced flush, not a per-edit call.

Server-side `apply_edits` (no in-session `project`) persists on its own; no save needed.

### 6. Render

Render only persisted confirmed state. Use `render_clip({ result_id, quality?, fps?, method? })`,
then poll `get_clip` with bounded backoff until terminal status. Stop polling on success,
failure, cancellation, or server stop instruction.

`get_clip` returns `rendering_status`, `render_status`, `browser_render_ready`, and
`download_url` (CloudFront-signed, ~1h TTL, null until complete). Deliver the URL when it
appears, and note the expiry.

- `method: "cloud"` (default choice) renders on the backend and uploads itself.
- `method: "browser"` encodes with WebCodecs in the widget and needs a three-step upload:
  `request_render_upload` → PUT the bytes to `upload.url` echoing every `upload.headers`
  entry → `confirm_render_upload` with the returned `version`. Skipping the confirm leaves
  the render unpersisted. Only attempt this when `browser_render_ready` is true.

### 7. Publish

Once the render is complete, hand off to the `vdclip-publish` skill for posting,
scheduling, and calendar management. Never publish without explicit user approval of
destination, copy, and time.

## Recovery

Read [recovery.md](references/recovery.md) for exact retry behavior.

- Conflict: reopen project, restate changed context, create fresh preview, request approval again if destructive.
- Invalid or expired confirmation: create fresh preview. Never reconstruct token.
- Validation error: fix rejected field only. Do not weaken schema.
- Authentication or scope error: stop and ask user to reconnect or grant required scope.
- Unknown completion after write: read current project or job status before any retry.

## Response style

Lead with outcome. Name project and visible change. Include warning or blocker next. Offer no more than three concrete next actions.
