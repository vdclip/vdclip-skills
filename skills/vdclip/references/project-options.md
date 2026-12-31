# create_project options for clipping, captions and editor

For `ai_image`, `ai_video` and `ai_audio`, see [create-media.md](create-media.md).

| `type` | Effect | When it is charged |
| --- | --- | --- |
| `clipping` | Several short clips from the best moments | When created |
| `captions` | Captions on the whole video | When created |
| `editor` | An editable project, with no AI | When exported |

## Source

- `video_url`: any public video URL for `clipping` and `captions`, where it is required. For
  `editor`, a `video_url` from an import.
- `video_urls` and `video_titles` (`editor` only): one to five imported videos and their
  titles, in the same order.
- `title` (`editor` only): up to 500 characters. Clips take the title from the source video.
- `range_start` and `range_end` (`clipping` and `captions`): process only this part of the
  video, in seconds.

## language (required for clipping and captions)

The language spoken in the video. Not accepted for `editor`.

`en` `pt` `es` `fr` `de` `it` `nl` `ru` `ar` `hi` `ja` `ko` `id` `pl` `uk` `sv` `no` `da`
`fi` `cs` `ro` `ca`

## category

Ask the user if you do not know it. Omitted means `other`.

`comedy` `podcast` `motivational_speech` `how_to` `music` `tech` `fitness_health` `tutorial`
`gaming` `interview` `product_review` `fashion_beauty` `commentary` `challenge` `listicle`
`marketing` `vlog` `sports_commentary` `movies` `series` `qa` `webinar` `recipes` `academic`
`news` `unboxing` `travel_vlogs` `church` `politics` `kids` `entertainment` `reaction`
`finance` `automotive` `other`

## aspect_ratio

`9:16` (default, vertical), `16:9` (horizontal), `1:1` (square) or, for `clipping` and
`captions`, `auto` (keep the source).

## clip_durations (clipping only)

A list of lengths. Omitted means `auto`.

`auto` `<30s` `30s-60s` `60s-90s` `90s-3m` `5m-10m` `15m-30m`

## preset_id

The slug of a built-in caption style, or the id of a saved template from `list_templates`.
Omitted means the account's default.

`vdclip-impact` `wave` `shake` `tiktok-viral` `instagram-story` `youtube-shorts` `power`
`attention` `neon-pink` `neon-cyan` `clean` `hormozi` `spotlight` `karaoke-classic`
`slide-in` `stomp` `pop-words` `typewriter`
