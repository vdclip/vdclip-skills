# Editing a clip

## Open and inspect

```
Open clip <clip_id> in the editor and tell me what's on the timeline —
overlays, captions, music, aspect ratio.
```

## Restyle captions

```
Open clip <clip_id> and restyle the captions.
Show me the available presets first, then apply the one I pick.
Preview before applying.
```

## Fix caption text

```
In clip <clip_id>, the captions say "<wrong text>" — it should be "<right text>".
Fix just that, preview it, then save.
```

## Add background music

```
Add background music to clip <clip_id>.

Here's the track: <public audio URL>
Keep it quiet under the dialogue, with a short fade in and out.
Preview before applying.
```

## Make it vertical

```
Change clip <clip_id> to 9:16 vertical.
Show me the preview before you apply it, and tell me if any overlay ends up
cropped out of frame.
```

## Remove something (destructive)

```
In clip <clip_id>, remove the <describe overlay> overlay.

Preview it first and show me exactly what will be removed. I'll confirm before
you apply.
```

## Apply the brand kit

```
Apply my brand kit to clip <clip_id> — colors, fonts, logo.
Check my plan allows it first, then preview.
```

## Batch several edits atomically

```
On clip <clip_id>, do all of this in one atomic change:
- apply the <preset> caption preset
- set it to 9:16
- add my brand colors

Preview the whole batch first, then apply and save.
```

## Render it

```
Render clip <clip_id> at the highest quality my plan allows.
Poll for status and give me the download link when it's ready — tell me how long
the link stays valid.
```
