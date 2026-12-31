# Post now or at a set time

Posts are public. Nothing goes out until the user approves the preview.

## 1. List the accounts

`list_social_accounts({ for_posting: true })` returns each account with `connection_id`,
`platform` and `needs_reauth`, and `post_options`, what each connected network accepts. An
account with `needs_reauth: true` cannot post until the user reconnects it in VDClip.

## 2. Get the preview

```
publish_post({ media_ids?, title, description?, connection_ids, scheduled_date?, options? })
```

- `media_ids`: one clip or image, from `list_clips` or an import. A clip made in VDClip
  must be exported first ([rendering.md](rendering.md)).
- `description` is the caption. TikTok videos, Instagram, LinkedIn and Threads show only it.
  `title` appears on YouTube, Facebook videos and TikTok photos.
- `scheduled_date`: ISO 8601 with the user's offset, at :00 or :30. Omit to post now.
- `options`: per network, for example `{"tiktok": {"privacy": "feed"}}`. TikTok and YouTube
  need `privacy`. Use only the values in `post_options`, and ask the user when they matter.

Some apps also list `publish_clip`, the previous name of the same tool. Use it only if
`publish_post` is not in your tool list. If neither is there, the permission to publish is
probably missing ([connection.md](connection.md)).

Send only the inputs your tool shows. If it has no `confirmation_token`, the app kept an older
copy of it, and **it posts as soon as it is called, with no preview**. Show the accounts, the
text and the time yourself, and call it only after the user approves.

## 3. Show it, then confirm

Show the accounts, the text, the time and every item in `preview.notices`. After the user
approves, repeat the same call with `confirmation_token`. If anything changes, ask for a new
preview.

It returns `post_ids`. A network can still refuse a post after that: check `list_calendar`
before saying it is live.

## What each network takes

| | TikTok | Instagram | YouTube | Facebook | LinkedIn | Threads |
| --- | --- | --- | --- | --- | --- | --- |
| Video | yes | yes | yes | yes | yes | yes |
| Photo | yes | yes | no | yes | yes | yes |
| Story | no | yes | no | yes | no | no |
| Text only | no | no | no | yes | yes | yes |

- **Photo:** the Instagram feed takes shapes from 4:5 to 1.91:1. A story takes any.
- **Story:** `options` with `privacy: "story"` in the network, for example
  `{"instagram": {"privacy": "story"}}`. It shows no title or caption and disappears
  after 24 hours. A video from 3 seconds to 10 minutes works; over 60 seconds it becomes
  several stories in order.
- **Text only:** omit `media_ids` and send a `description`.

## Manage posts

- `list_calendar({ start_date?, end_date? })`: scheduled and published posts. Dates are in UTC
  and `end_date` is exclusive, so compare `scheduled_date` in the user's time. `stats` has the
  posts used and the limits for the day and the month.
- `reschedule_post({ post_id, title?, description?, scheduled_date?, options? })`: send only
  what changes. It applies at once, with no preview, so confirm the change first.
- `cancel_post({ post_ids })`: cannot be undone. Confirm the exact posts first.

For many clips at once, see [scheduling.md](scheduling.md).
