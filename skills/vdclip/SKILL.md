---
name: vdclip
description: Create, export and publish short-form video with VDClip. Use for "clip this video", "make shorts from this YouTube link", "add captions/subtitles", "find the best moments", creating an image, video or audio with VDClip where the connector offers it, reading what a clip says and when, opening a clip in the VDClip editor, exporting an MP4, checking the VDClip account, posting or scheduling clips, photos, stories or text to TikTok, Instagram, YouTube, Facebook, LinkedIn or Threads, managing the VDClip calendar, and seeing how the connected accounts are doing.
license: MIT
compatibility: Requires the VDClip MCP connector (https://mcp.vdclip.com/mcp) and an authenticated VDClip account.
---

# VDClip

Turn long video into short-form content: make clips with AI, export them, and publish.
Every job runs against the user's real account. Credits get spent and posts go out
publicly, so quote costs and confirm before acting.

## Non-negotiable rules

- **Money and reach need approval.** Tell the user the credit cost before `create_project`
  with `clipping` or `captions`, and before `render_clip` on an editor project. AI media and
  every post have their own preview: show it and wait for a yes.
- **A `confirmation_token` stands for the user's approval.** Send it only after they approve
  that exact preview. It works once, for 5 minutes, with the same arguments.
- **A posting tool with no `confirmation_token` input posts as soon as it is called.**
  `publish_post` and `schedule_clips_bulk` have that input now, but an app can keep an older
  copy of them. There is no preview there: show the accounts, the text and the time yourself,
  and wait for a yes before calling it.
- **Never invent an id.** `project_id`, `result_id`/`clip_id`, `media_id`, `connection_id` and
  `post_id` all come from tool results. A `preset_id` comes from `list_templates` or from the
  built-in styles in [project-options.md](references/project-options.md).
- **Never blind-retry a write.** After a timeout or an uncertain result, read the current
  state first (`list_projects`, `get_clip`, `list_calendar`). A blind retry posts or charges
  twice.
- **`cancel_post` cannot be undone.** Confirm the exact posts first.
- **Report reality.** Surface notices, skipped clips and errors. Never claim a result the
  tool output does not show.

## Pick the workflow

| User wants | Go to |
| --- | --- |
| Clips or captions from a video | [create-clips.md](references/create-clips.md) |
| To use a photo or video of their own | [files.md](references/files.md) |
| An image, video or audio made from a prompt, only if `list_generation_models` is in your tool list | [create-media.md](references/create-media.md) |
| To know what a clip says, and when | [transcript.md](references/transcript.md) |
| To change an existing clip | [editing.md](references/editing.md) |
| An MP4 file to download | [rendering.md](references/rendering.md) |
| To post now or at a set time | [publishing.md](references/publishing.md) |
| To schedule many clips | [scheduling.md](references/scheduling.md) |
| To know how their accounts or posts are doing | [analytics.md](references/analytics.md) |

### 1. Create clips (costs credits)

`get_account` (plan and credits) → `estimate_cost` → confirm with the user →
`create_project` → poll `get_project_status` → `list_clips`. Ask for the content category and
the clip length before creating. Every option is in
[project-options.md](references/project-options.md).

### 2. Review

`list_clips` returns each clip with a score from 0 to 100. `get_transcript` returns the timed
text, and `get_project_summary` says what is on the timeline. `rate_clip` records a like or a
dislike.

Clips are edited in the VDClip editor, not in the chat. Give the user the `editor_url` that
`get_project_summary` returns.

### 3. Export

`render_clip` → poll `get_clip` until `render_status` is `completed` or `failed` → hand over
`download_url`. Clips and captioned videos were paid at creation, so exporting them is free.
Editor projects are charged here.

### 4. Publish

`list_social_accounts` with `for_posting: true` → `publish_post` without a token, which
returns a preview → show it → after the user approves, the same call with
`confirmation_token`. Use `schedule_clips_bulk` for many clips, and `list_calendar`,
`reschedule_post` and `cancel_post` to manage them.

For a read-only link instead of a post: `set_project_share`.

## When things fail

[recovery.md](references/recovery.md) has every error code. The short version:

- **`insufficient_credits`**: say how many credits are missing and stop.
- **`plan_gated` / `quota_exceeded`**: say what is not available or which limit was reached.
  Do not work around it.
- **`unauthorized` / `forbidden`**: follow the message. Usually the user has to reconnect or
  grant a permission.
- **`invalid_confirmation` / `cost_changed`**: ask for a new preview and show it again. If you
  had already sent that token, check first whether it went through.
- **Unknown outcome after a write**: read the current state before any retry.

Not every app sees the same tools: use the ones in your tool list, with the inputs they show.
Setup, permissions and missing tools: [connection.md](references/connection.md).

## Response style

Lead with the outcome: name the project and what changed, or the cost about to be spent.
Put notices and blockers next. Offer at most three concrete next actions.
