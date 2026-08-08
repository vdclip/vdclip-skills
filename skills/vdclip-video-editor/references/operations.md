# Semantic editing operations

Use exact `op` names and seconds-based parameters. Target IDs come from project summary.

## Timeline

- `add_overlay`: add validated overlay draft at optional time anchor and row.
- `edit_overlay`: patch bounded overlay fields.
- `remove_overlay`: remove one or more IDs, optionally ripple same row. Destructive.
- `remove_time_range`: ripple-cut range across every row. Destructive.
- `duplicate`: copy overlay at optional time anchor.
- `split_at`: split overlay at absolute seconds.
- `reorder_rows`: map old row numbers to new row numbers.

```json
{
  "result_id": "result_123",
  "base_version": "etag-value",
  "operations": [
    { "op": "split_at", "params": { "id": 7, "atSeconds": 12.4 } },
    { "op": "remove_overlay", "params": { "id": 8, "ripple": true } }
  ]
}
```

Preview this batch because removal is destructive.

## Position and format

- `move_overlay`: move visual overlay up, down, left, or right by relative amount or explicit pixels.
- `set_aspect_ratio`: choose supported ratio such as `9:16`, `16:9`, `1:1`, `4:5`.
- `set_background_color`: set canvas color.
- `set_project_settings`: update title, duration, aspect ratio, background, or frame decoration.
- `set_keyframes`: replace transform or camera keyframes, with `timeSeconds` only.
- `set_face_motion`: enable or disable AI face tracking for target video.

## Audio and playback

- `set_overlay_volume`: volume from 0 to 1.
- `set_speed`: playback multiplier from 0.25 to 4.
- `set_fades`: fade-in or fade-out duration from 0 to 10 seconds.
- `set_transition`: set transition or `null` to clear.
- `add_music`: add library or signed audio source with volume, fades, and loop.

## Captions, text, and brand

- `apply_caption_preset` or `set_caption_preset`: apply known caption preset ID.
- `apply_text_preset`: apply known text preset to target ID.
- `edit_caption_text`: find and replace text in caption segments.
- `set_caption_text`: replace full caption text.
- `apply_template`: apply bounded template payload returned by template tools.
- `apply_brand_kit`: apply bounded colors, fonts, and logo payload.

## Media and decoration

- `add_video`: add signed URL or library reference.
- `add_image`: add signed image, duration, dimensions, and append mode.
- `add_emoji`: add emoji with percentage position, duration, and size.
- `add_sticker`: add library sticker ID or emoji.

## Good multi-operation request

```json
{
  "result_id": "result_123",
  "base_version": "etag-value",
  "operations": [
    { "op": "set_aspect_ratio", "params": { "aspectRatio": "9:16" } },
    { "op": "apply_caption_preset", "params": { "presetId": "bold-pop" } },
    {
      "op": "add_music",
      "params": { "src": "media_456", "volume": 0.18, "fadeIn": 0.8, "fadeOut": 1.2, "loop": true }
    }
  ]
}
```

Preview when user needs visual comparison. Apply directly only when intent is exact, non-destructive, and user asked execution.
