---
name: vdclip
description: Create, edit, render, and publish short-form video with VDClip. Use for "clip this video", "make shorts from this YouTube link", "add captions/subtitles", "find the best moments", editing a clip's timeline, captions, music, brand kit or aspect ratio, making a TikTok/Reels/Shorts vertical cut, rendering or exporting an MP4, checking credits or plan limits, and posting or scheduling clips to TikTok, Instagram, YouTube or Facebook.
license: MIT
compatibility: Requires the VDClip MCP connector (https://mcp.vdclip.com/mcp) and an authenticated VDClip account.
---

# VDClip

Turn long video into short-form content: generate clips with AI, edit them, render, and
publish. Every job runs against the user's real account — credits get spent and posts go
out publicly, so quote costs and confirm before acting.

## Non-negotiable rules

- **Money and reach need approval.** Quote the credit cost before `create_project`. Get
  explicit approval of destination, copy, and time before publishing or scheduling.
- **Never invent an id.** `project_id`, `clip_id`, `overlay_id`, `preset_id`, `account_id`,
  `post_id`, and media `src` all come from tool results.
- **Seconds at every boundary.** Never send `frame`, `frames`, `fps`, or `durationInFrames`
  in project data. `EDITOR_FPS=30` is fixed internal behavior.
- **Preview before destroying.** Destructive edit operations are `remove_overlay` and
  `remove_time_range`; they need a `confirmation_token` from `preview_edits`. `cancel_post`
  is destructive too and cannot be undone.
- **Never blind-retry a write.** After a conflict, timeout, or uncertain result, read the
  current state first. A blind retry double-posts or clobbers a concurrent edit.
- **Report reality.** Surface warnings, empty diffs, and skipped clips. Never claim a
  visible change the diff does not show.
- Send at most 20 operations per `apply_edits` call, preserving user intent and order.

## Pick the workflow

| User wants | Go to |
| --- | --- |
| Clips or captions from a video URL | [create-clips.md](references/create-clips.md) |
| Change an existing clip | [editing.md](references/editing.md) |
| Post or schedule to social | [publishing.md](references/publishing.md) |

### 1. Create — AI pipeline, costs credits

`get_account` (plan, credits) → `estimate_cost` (clipping 1 credit/min, captions 2) →
confirm with user → `create_project` → poll `get_project` → `list_clips`.

Ask for content category and clip length before creating; call `list_templates` if the
user wants a style preset. Enums and failure codes are in
[create-clips.md](references/create-clips.md) and
[project-options.md](references/project-options.md).

### 2. Edit — preview, apply, save

`open_project` or `get_project_summary` → plan operations → `preview_edits` →
`apply_edits` (with `confirmation_token` if destructive) → `save_project`.

`apply_edits` does **not** always persist: on the widget path it returns unpersisted and
the edit is lost without `save_project`. Full flow in [editing.md](references/editing.md),
the 29 operations in [operations.md](references/operations.md), and how to source media in
[media.md](references/media.md).

### 3. Render

`render_clip` → poll `get_clip` until terminal → hand over `download_url` (signed, ~1h TTL).
`method: "browser"` additionally needs `request_render_upload` → PUT → `confirm_render_upload`.

### 4. Publish

`list_social_accounts` → confirm with user → `publish_clip` (one clip) or
`schedule_clips_bulk` (many) → manage via `list_calendar`, `reschedule_post`, `cancel_post`.
Rules and limits in [publishing.md](references/publishing.md) and
[scheduling.md](references/scheduling.md).

## When things fail

[recovery.md](references/recovery.md) has the exact retry behavior. The short version:

- **Conflict** — reopen the project, rebuild the preview from the latest version, ask again
  if destructive.
- **Invalid or expired confirmation** — create a fresh preview. Never reconstruct a token.
- **Insufficient credits** — stop and say how short the user is. Do not retry.
- **Plan-gated** — name the feature and the tier that unlocks it. Do not work around it.
- **Auth or scope error** — ask the user to reconnect or grant the scope.
- **Unknown outcome after a write** — read current state before any retry.

## Setup

MCP endpoint `https://mcp.vdclip.com/mcp`; per-host install notes in
[host-setup.md](references/host-setup.md). Authenticate through the host's OAuth flow and
never store tokens in files.

## Response style

Lead with the outcome — name the project and the visible change, or the cost about to be
spent. Put warnings and blockers next. Offer at most three concrete next actions.
