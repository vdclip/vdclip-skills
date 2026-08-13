# Inspecting a clip

Chat-driven editing is currently paused on the connector: the agent can read a clip and
open it in the visual editor, but changes are made in the editor itself. These prompts are
written for that.

## Open it in the editor

```
Open clip <clip_id> in the VDClip editor and tell me what's on the timeline —
length, aspect ratio, and what overlays are there.
```

## Read it without opening the editor

```
Give me a summary of clip <clip_id> — duration, format, and how many overlays of
each kind. Don't open the editor.
```

## What does it say, and when

```
Read me the transcript of clip <clip_id> with timestamps.
```

## Find a moment by content

```
In clip <clip_id>, where does it talk about <topic>? Give me the start and end time.
```

## Check the hook

```
Show me the first few seconds of text in clip <clip_id> and its virality score.
Is the hook in the first 3 seconds?
```

## I want to change something

```
I want to restyle the captions on clip <clip_id>.
Tell me what's there now, and give me the editor link so I can do it.
```

## Render it

```
Render clip <clip_id> at the highest quality my plan allows.
Poll for status and give me the download link when it's ready — tell me how long
the link stays valid.
```

## Render an editor project (costs credits)

```
I want to export project <project_id>. It's an editor project, so quote the render
cost first and wait for my go-ahead.
```
