# See what is in a clip and open the editor

Clips are edited in the VDClip editor. No tool changes captions, music, crop, timing or
brand, so do not offer to do it. Say so plainly and give the link in the same answer.

1. Find the clip with `list_clips` (or `list_projects`, then `list_clips`).
2. `get_project_summary({ result_id })` returns `summary` and `editor_url`.
3. Answer from the summary, or give the user `editor_url` to make the change.
4. When they finish, export the clip again ([rendering.md](rendering.md)) before posting it.

The summary has the title, the length, the format and `overlays`, the items on the timeline
with their type, start and end in seconds, and a short label. The label is only an excerpt:
use `get_transcript` for what is said.

## Start an editor project

`create_project({ type: "editor", video_urls?, title? })` creates an editable project with no
AI. It is free until it is exported. The videos must be the user's own, as the `video_url` of an
import ([files.md](files.md)); with none, the project starts blank. It returns `editor_url`.
