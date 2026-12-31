# Export an MP4

"Render it", "export it", "download it" and "I want the file" all mean `render_clip`. A clip
must be exported before it can be posted.

1. **Editor projects only:** tell the user the price first, with
   `estimate_cost({ type: "editor", duration_seconds })`. The length is in
   `get_project_summary`: round it up to a whole number. Clips and captioned videos were paid
   at creation, so do not quote a price for them.
2. `render_clip({ result_id })`.
3. Poll `get_clip({ result_id })`, waiting longer between calls, until `render_status` is
   `completed` or `failed`.
4. Give the user `download_url`. It expires in about an hour: call `get_clip` again for a new
   one.

The user can also export on the VDClip screen. `request_render_upload` and
`confirm_render_upload` belong to that screen: do not call them.

| Situation | What to do |
| --- | --- |
| `insufficient_credits` on an editor project | Say how many credits are missing and stop |
| Still rendering | Keep polling. Do not start another export |
| `render_status: failed` | Say so, and offer to try once more |
| No answer from `render_clip` | Check `get_clip` before calling it again |

Images, videos and audio made with AI need no export: `list_clips` already returns their
`download_url`.
