---
name: vdclip-publish
description: Publish or schedule VDClip clips to connected social accounts, and manage the posting calendar. Use for "post this to TikTok/Instagram/YouTube", "schedule these clips", "spread these over the week", "what's scheduled", "move that post", "cancel that post", or sharing a project by public link.
---

# VDClip: publish & schedule

Publish a rendered clip to connected social accounts, or distribute many clips over time.
Every action here is **user-visible on external platforms** — confirm before acting.

## Non-negotiable rules

- Publish or schedule only after explicit user approval of destination, copy, and time.
- Account fields are copied verbatim from `list_social_accounts`. Never construct or guess
  `account_id`, `connection_id`, `platform`, `user_name`, or `user_handle`.
- Only render-complete clips can be published. Check `rendering_status` from `list_clips`
  or `get_clip` first.
- `cancel_post` is destructive and irreversible — a cancelled post cannot be un-cancelled,
  only re-scheduled from scratch. Confirm the exact posts before calling.
- Never retry a publish after a timeout or uncertain result. Read `list_calendar` first to
  see whether it landed; a blind retry double-posts.
- Never imply platform success before a terminal status comes back.

## Workflow

### 1. List destinations

`list_social_accounts` returns each connected account with `account_id`, `platform`,
`connection_id`, `user_name`, `user_handle`, and whether it is active.

Pass those objects through unchanged into `accounts`.

### 2. Confirm with the user

Show destination(s), the title, the description, and the time. Get an explicit yes.

### 3a. Publish or schedule one clip

```
publish_clip({ clip_id, title, description?, accounts, is_scheduled?, scheduled_date? })
```

- `accounts`: 1–20 entries from `list_social_accounts`.
- `title`: 1–500 chars. `description`: up to 5000.
- Immediate: omit `is_scheduled` or set it `false`.
- Scheduled: `is_scheduled: true` **and** `scheduled_date` (ISO 8601).

### 3b. Schedule many clips

Use this only for multiple clips — see [scheduling.md](references/scheduling.md) for the
distribution rules and limits.

```
schedule_clips_bulk({ clip_ids, accounts, frequency, start_datetime, timezone?, clip_overrides? })
```

Returns `total_created`, `total_requested`, `post_ids`, `schedule_preview`, and skipped
clips (e.g. not rendered). **Report skipped clips** — do not present a partial schedule as
complete.

### 4. Manage the calendar

- `list_calendar({ start_date?, end_date?, cursor? })` — scheduled/published posts in
  `YYYY-MM-DD` range, plus plan quota counters (`day_used`/`day_limit`,
  `month_used`/`month_limit`). Check quota before promising a schedule.
- `reschedule_post({ post_id, title?, description?, ... })` — partial PATCH; omitted fields
  keep their current value. `post_id` comes from `list_calendar`.
- `cancel_post({ post_ids })` — 1–100 ids. Destructive; confirm first. Pass a
  single-element array to cancel one.

## Public link sharing

For a read-only link instead of a social post:

- `get_project_share({ project_id })` — current `external_id` and visibility.
- `set_project_share({ project_id, visibility })` — `public` exposes the finished clips,
  `private` restricts them. Defaults to `public` when omitted.

## Failure handling

| Situation | Action |
| --- | --- |
| Plan forbids scheduling | Stop; explain the plan gate. Do not retry |
| Daily/monthly quota hit | Show `day_used`/`day_limit`; offer a later date |
| Clip not rendered | Render it first (`vdclip-video-editor`), then publish |
| Account disconnected | Ask the user to reconnect; do not substitute another account |
| Timeout / unknown result | `list_calendar` to check, then decide. Never blind-retry |

## Response style

Lead with what was posted or scheduled, where, and when. Give post or schedule ids. Name
skipped clips and quota limits explicitly. Offer at most three next actions.
