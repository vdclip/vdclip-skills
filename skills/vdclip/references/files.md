# Using the user's own photo or video

These tools bring a file into VDClip. They post nothing and spend no credits. Each app has the
ones it can use, so use the one in your tool list. If there are several, take the first that
fits:

| Tool | Where | When | Limits |
| --- | --- | --- | --- |
| `import_chat_file` | ChatGPT | The user attached the file in the chat | Photo 25 MB, video 200 MB |
| `import_local_file` | Codex, Claude Code and other apps | The file is on the computer and you can run commands there | Photo 25 MB, video 500 MB |
| `import_file` | Claude, and apps that support MCP file uploads | The user attached the file in the chat | Photo 25 MB, video 500 MB |
| `upload_file` | Any chat that shows screens | None of the others works: the user picks the file on a VDClip screen | Photo 25 MB, video 10 GB |

Formats: JPEG, PNG and WebP photos; MP4, MOV, WebM and AVI videos. An iPhone HEIC photo has to
be sent as JPEG.

## How each one works

- **`import_chat_file` and `import_file`** take the attachment in `file`. The app fills it in:
  never make one up. Claude sends attachments only to a connector added from its directory. If
  the file does not arrive, nothing was imported: use `import_local_file` if you have it, or
  `upload_file`.
- **`import_local_file`** takes two calls, with a command between them:
  1. Send `name`, with the extension, and `size`, the exact number of bytes. It returns
     `command` and `upload_id`, and nothing is imported yet.
  2. Run `command` in a POSIX shell (Git Bash on Windows), with `FILE_PATH` replaced by the
     path in single quotes. It works once, within an hour, for a file of exactly that size.
  3. After it succeeds, call again with `upload_id` alone.
- **`upload_file`** takes no arguments. Call it and wait: the screen gives you the result. If
  the user sees no screen, they can upload the file at <https://app.vdclip.com>, and
  `list_projects` finds it.

If the answer is lost, look for the file in `list_projects` before importing it again. The same
photo imported twice becomes two.

## What comes back

- `media_id`, for photos and MP4 videos: pass it in `media_ids` of `publish_post` to post the
  file as it is, with no export and no credits.
- `video_url`, for videos: pass it to `create_project` to cut, caption or edit it.

Some videos return only `video_url` and cannot be posted as they are:

- **MOV, WebM and AVI:** to post one whole, ask the user for it as an MP4. Clipping or
  captioning it spends credits, and the result can be posted.
- **Over 500 MB:** it cannot be posted whole from the chat. Clip it, caption it or, if it is an
  MP4, open it as an `editor` project.
- **An MP4 with no `media_id`:** follow the message in the result. It says whether to look in
  `list_projects` first or to go through an `editor` project, which is charged when exported.
