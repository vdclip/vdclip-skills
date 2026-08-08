# create_project options

Full parameter reference for `create_project`. Only `type`, `video_url` and `language`
are required.

## type (required)

| Value | Effect | Cost |
| --- | --- | --- |
| `clipping` | Generates multiple short clips from the source | 1 credit / minute |
| `captions` | Adds captions to the video | 2 credits / minute |

## video_url (required)

Public source URL (YouTube and similar). Must be a valid URL, max 2000 characters.

## language (required)

Transcription and caption language — must match the **spoken audio**, not the chat language.

`en` `pt` `es` `fr` `de` `it` `nl` `ru` `ar` `hi` `ja` `ko` `id` `pl` `uk` `sv` `no` `da`
`fi` `cs` `ro` `ca`

There is no tool to re-transcribe an existing project into another language. If the user
picked wrong, create a new project.

## category (optional, ask the user)

Helps the AI choose better cuts. Omitting it means `other`.

`comedy` `podcast` `motivational_speech` `how_to` `music` `tech` `fitness_health`
`tutorial` `gaming` `interview` `product_review` `fashion_beauty` `commentary`
`challenge` `listicle` `marketing` `vlog` `sports_commentary` `movies` `series` `qa`
`webinar` `recipes` `academic` `news` `unboxing` `travel_vlogs` `church` `politics`
`kids` `other`

## aspect_ratio (optional)

`9:16` (default, vertical) · `16:9` · `1:1` · `auto`

## clip_durations (optional, clipping only)

Array of length buckets, max 20 entries. Omit for `auto`.

`auto` `<30s` `30s-60s` `60s-90s` `90s-3m` `5m-10m` `15m-30m`

## preset_id (optional)

Caption/style preset. Call `list_templates` first — it returns saved templates with
`id`, `name` and `is_default`. Pass the chosen `id` here. Omitting it uses the default
preset.

## Output

`create_project` returns:

- `project_id` — poll with `get_project`, then `list_clips`
- `credits_consumed` — what this job cost
- `credits_remaining` — balance after the job
- `plan_tier` — plan the project was created under
