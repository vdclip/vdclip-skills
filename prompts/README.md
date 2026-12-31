# Prompts

Ready-to-use prompts for the VDClip skill. Copy one, replace the `<...>` placeholders,
and paste it into your agent.

| File | Covers |
| --- | --- |
| [create-clips.md](create-clips.md) | Turning a video URL into clips or captions |
| [edit-clip.md](edit-clip.md) | Reading a clip and its transcript, and getting the editor link |
| [files-and-media.md](files-and-media.md) | Using your own files, and creating images, video or audio |
| [render-and-publish.md](render-and-publish.md) | Exporting, posting, scheduling, and seeing results |
| [troubleshooting.md](troubleshooting.md) | Recovering when something fails |

## Two ways to invoke

**Implicit** — just describe the task. The agent matches your wording against the skill's
description and loads it.

**Explicit** — name the skill to force it:

- `$vdclip` — the whole connector: create, inspect, export, publish, measure

## Writing your own

The prompts that work best here state the **goal and the constraints**, then let the agent
pick the tools. Prompts that dictate a tool sequence tend to fight the skill's own safety
flow — the quote-before-spending and confirm-before-publishing steps exist for a reason.

Worth including when relevant: your budget in credits, the spoken language of the video,
the target platform, and whether you want to approve before anything is published.
