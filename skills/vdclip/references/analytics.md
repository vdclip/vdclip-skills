# See how accounts and posts are doing

- `get_social_analytics({ range?, connection_ids?, top_posts? })`: followers and growth of
  each account, what was gained in the period against the one before it, and the most viewed
  posts. `range` is `7d`, `15d`, `30d` or `90d`. The totals add up every account: to compare
  networks, call once per network with its `connection_ids`.
- `list_social_posts({ connection_id, limit?, cursor? })`: what is already published on one
  account, including posts made outside VDClip. It has no views or likes, leaves out stories,
  and does not work for a personal LinkedIn profile.
- `list_calendar`: what is scheduled ([publishing.md](publishing.md)).

## Read the numbers correctly

- Analytics covers only the posts VDClip tracks, not everything on the account. Say so when
  it matters.
- A post tracked for the first time in the period can count earlier views as gained.
- `has_tracking_scope: false` means the account has no metrics yet. Reconnecting it in VDClip
  may fix that, except for a personal LinkedIn profile.
- The totals in `top_posts` are cumulative, not gains in the period.
- `null` means unknown, not zero. In `top_posts`, a 0 can also mean there was no reading.
- Analytics is not in every plan. If the answer is `plan_gated`, say it is not available on
  the user's plan.
