## What changes

<!-- One or two sentences. If it fixes an issue, link it. -->

## Verified against the connector

<!--
This is the question that matters. Every claim in this repo is a claim about what
mcp.vdclip.com actually does, and a plausible-sounding wrong one sends an agent to spend a
user's credits on the wrong thing. Say how you know: a real tool call, an error code you
saw, the tool's schema. "It reads better this way" is a fine reason for prose, not for
behaviour.
-->

- [ ] I called the tools involved, or this change touches no behavioural claim.

## Checks

- [ ] `./scripts/validate.sh` passes.
- [ ] Detail went into `references/`, not `SKILL.md`. `SKILL.md` is loaded on every
      activation; references load only when a task reaches for them, so anything that is not
      a rule or a router line costs every user context they will not use.
- [ ] `CHANGELOG.md` updated under `## [Unreleased]`, if a user would notice.
- [ ] No access tokens, signed URLs, account ids or real project ids in the diff.
