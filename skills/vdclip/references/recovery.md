# When a call fails

A failed call returns `errors`, each with a `code` and a `description` that says what to do. Some
also have `retryable`, `retry_after`, `required_scope` or `param`. A wrong argument or an unknown
tool can come back as a protocol error with no `code`: read the text, and check your tool list.

| `code` | What it means | What to do |
| --- | --- | --- |
| `unauthorized` | Not signed in, or the session ended | Ask the user to reconnect VDClip |
| `forbidden` | A permission is missing, or VDClip refused it | Follow the message. Name `required_scope` if there is one |
| `not_found` | The id does not exist or is not the user's | Read it again from a list. Never guess an id |
| `insufficient_credits` | Not enough credits | Say how many are missing and stop |
| `plan_gated` | The user's plan does not include it | Say it is not available on their plan and stop |
| `quota_exceeded` | A limit was reached | Say which limit and offer a later time |
| `invalid_input` | A value was refused | Fix the field in `param` |
| `invalid_confirmation` | The token expired, was used, or the request changed | If you had already sent that token, it may have worked: check as in the table below. Otherwise ask for a new preview and show it |
| `cost_changed` | The price changed after the preview | Show the new price and ask again |
| `conflict` | Something changed meanwhile | Read the current state, then decide with the user |
| `rate_limited` | Too many calls | Wait `retry_after`, then try once |
| `upstream_error`, `upstream_unavailable`, `upstream_timeout` | VDClip or a network did not answer | Retry a read once. For a write, see below |

## A write with no clear answer

It may have worked. Read before deciding:

| Call | Read first |
| --- | --- |
| `create_project` | `list_projects` |
| `render_clip` | `get_clip` |
| `import_file`, `import_chat_file`, `import_local_file`, `upload_file` | `list_projects` |
| `publish_post`, `schedule_clips_bulk`, `reschedule_post`, `cancel_post` | `list_calendar` |

Repeat it only when the read shows it did not happen.
