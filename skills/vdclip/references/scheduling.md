# Schedule many clips

`schedule_clips_bulk` spreads clips over time across accounts. For one clip, use
[publishing.md](publishing.md).

| Field | Required | Value |
| --- | --- | --- |
| `clip_ids` | yes | 1 to 50, from `list_clips` |
| `connection_ids` | yes | 1 to 10, from `list_social_accounts` |
| `frequency` | yes | `2h` `4h` `12h` `1d` `2d` `1w`, the time between posts |
| `start_datetime` | yes | First post, ISO 8601 with the user's offset |
| `timezone` | yes | The user's, for example `America/Sao_Paulo` |
| `clip_overrides` | no | `title` and `description` for each `clip_id` |
| `options` | for TikTok and YouTube | Per network, as in `publish_post`. Those two need `privacy` |

If the tool in your list has no `confirmation_token` input, the app kept an older copy of it,
and it schedules as soon as it is called: show the clips, the accounts, the start and the
spacing yourself, and wait for a yes first. Otherwise:

1. Call it without `confirmation_token`. It returns a preview and schedules nothing.
2. Show the first post, the time between posts, the accounts, the most posts it can create
   (`max_posts`), the notices, and the clips in `will_skip` with the reason. The preview has no
   time for each post: say that the exact times come after confirming, and do not work them out.
   A clip that was not exported stays out: export it and ask for a new preview.
3. After the user approves, repeat the same call with the token.
4. Report the times in `schedule_preview`, and `skipped_clips` with the reasons. Never present a
   partial schedule as complete. If a time does not suit the user, `reschedule_post` moves it.

Posts go out between 08:00 and 22:00 in the user's timezone and within the plan's limits, so
the schedule can be longer than expected.
