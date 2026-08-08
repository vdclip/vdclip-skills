# Getting media into a project

Overlay operations that take a `src` (`add_music`, `add_image`, `add_video`, `add_sticker`)
need a library media id or a signed URL from one of the three routes below. Never
construct a URL by hand — an invented `src` fails validation or renders black.

Media kinds: `video` · `audio` · `image` · `sticker`

## 1. Stock search — video, image, sticker

```
search_library({ query, kind })
```

Returns provider items with `src` and `thumbnail`. `kind` defaults to `video`.

**Audio is not searchable.** `search_library({ kind: "audio" })` returns an empty list and
a message saying so — it is not provider-backed yet. For music, use route 2 or 3.

## 2. Import from a public URL — any kind

```
import_media({ url, kind })
```

Pulls the file into the user's VDClip library and returns the asset `src`. This is the
normal path for music: get a public audio URL from the user, import it, then use the
returned `src` in `add_music`.

## 3. Direct upload — the user's own file

Two steps, in order:

1. `request_upload_url({ filename, content_type })` → presigned PUT `url` plus `upload_id`
2. PUT the file bytes to that URL
3. `confirm_asset({ upload_id })` → asset `src` plus a signed playback URL

Skipping `confirm_asset` leaves the upload unregistered and unusable.

## add_music parameters

| Param | Notes |
| --- | --- |
| `src` | required — library media id or signed URL |
| `volume` | 0..1, default 0.5. Keep music low (≈0.1–0.3) under dialogue |
| `fadeIn` / `fadeOut` | seconds; avoids hard cuts |
| `loop` | repeat to fill duration |
| `mediaSrcDuration` | source length in seconds, when known |

## Caption and style presets

`apply_caption_preset` takes a `presetId`. Get valid ids from `list_templates`, which
returns the user's/team's saved templates with `id`, `name`, and `is_default`. Do not
guess a preset id.
