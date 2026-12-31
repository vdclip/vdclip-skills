# Create clips or captions with AI

Turn a video into short clips (`clipping`), or add captions to the whole video (`captions`).
Both **spend credits as soon as `create_project` is called**, so quote the cost and get an OK
first.

## 1. Quote the cost

`estimate_cost({ type, video_url })`, or pass `duration_seconds` if you know it. It returns
`cost`, `balance` and `affordable`. If `affordable` is false, say how many credits are missing
and stop.

For part of a long video, pass the length of that part as `duration_seconds`, then send
`range_start` and `range_end` to `create_project`. Only the processed part is charged.

## 2. Collect the options

Ask for what you do not know. All values are in [project-options.md](project-options.md).

- `language` is required and must match the **spoken audio**, not the chat language.
- `category` steers both the cuts and the captions.
- `clip_durations` sets the clip length (clipping only).
- `preset_id` sets the caption style. When the user names a built-in style, pass its slug.
  Call `list_templates` only for the user's saved templates, or when they want a style and
  have not said which: it opens a screen where they pick one.

For a file of the user's own, import it first: [files.md](files.md).

## 3. Create and follow

```
create_project({ type, video_url, language, category?, aspect_ratio?, clip_durations?, range_start?, range_end?, preset_id? })
```

It returns `project_id`, `credits_consumed` and `credits_remaining`. Poll
`get_project_status({ project_id })`, waiting longer between calls, and stop on `completed`
or `failed`.

| Reason for a refusal or failure | What to do |
| --- | --- |
| The video is too short | Clipping needs at least 2 minutes, captions 5 seconds |
| The video is too long | The maximum is 10 hours |
| VDClip is not taking videos from that site | Ask for the file or another link |
| Other videos are still processing | Wait for one to finish |
| `plan_gated` | An option, such as a clip length, is not in the plan. Say so and ask for another |
| The email is not confirmed | The user confirms it from the message VDClip sent |

## 4. Review the clips

`list_clips({ project_id })` returns, for each clip, `clip_id`, `title`, `description`,
`duration`, `score` (0 to 100, higher is better), `liked`, `disliked` and `rendering_status`.
Sort by `score` to find the best one.

- `list_projects` finds earlier work, at most 9 per page. One call is enough unless the user
  asks for more.
- `rate_clip({ result_id, rating })` records `like` or `dislike`. It does not delete the clip.
- `get_project_share({ project_id })` says whether the project already has a public link.
- `set_project_share({ project_id, visibility })` with `public` returns `share_url`, a link
  where anyone can see the finished clips. `private` closes it. Always send `visibility`: left
  out, it means `public`. Confirm before making a project public.

## Next steps

[transcript.md](transcript.md) to read a clip, [editing.md](editing.md) to change it,
[rendering.md](rendering.md) to export it, [publishing.md](publishing.md) to post it.
