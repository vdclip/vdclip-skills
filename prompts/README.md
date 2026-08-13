# Prompts

Ready-to-use prompts for the VDClip skills. Copy one, replace the `<...>` placeholders,
and paste it into your agent.

| File | Covers |
| --- | --- |
| [create-clips.md](create-clips.md) | Turning a video URL into clips or captions |
| [edit-clip.md](edit-clip.md) | Reading a clip, its transcript, and opening the editor |
| [render-and-publish.md](render-and-publish.md) | Rendering, posting, scheduling |
| [troubleshooting.md](troubleshooting.md) | Recovering when something fails |

## Two ways to invoke

**Implicit** — just describe the task. The agent matches your wording against each skill's
description and loads the right one.

**Explicit** — name the skill to force it:

- `$vdclip` — the whole connector: create, inspect, render, publish

## Writing your own

The prompts that work best here state the **goal and the constraints**, then let the agent
pick the tools. Prompts that dictate a tool sequence tend to fight the skill's own safety
flow — the quote-before-spending and confirm-before-publishing steps exist for a reason.

Worth including when relevant: your budget in credits, the spoken language of the video,
the target platform, and whether you want to approve before anything is published.
