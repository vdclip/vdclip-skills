# Exporting & publishing

## Post one clip now

```
Post clip <clip_id> to <platform>.

Caption: "<your caption>"

Show me my connected accounts first, then the preview, and wait for my OK before anything
goes out.
```

## Post a story

```
Post clip <clip_id> as a story on <Instagram or Facebook>.
Show me the preview first, and tell me if it goes out as more than one story.
```

## Post text only

```
Post this on <Threads, LinkedIn or Facebook>, with no media: "<your text>"
Show me the preview first.
```

## Schedule one clip

```
Schedule clip <clip_id> to <platform> for <date and time>, in <your timezone>.
Caption: "<your caption>"
Show me the preview and wait for my OK before scheduling.
```

## Spread a batch over the week

```
Schedule my top <N> clips from project <project_id> across <platform>.

Start <date>, one post every <2h|4h|12h|1d|2d|1w>, timezone <IANA timezone>.

Check my plan's daily and monthly limits first. Show me the preview before creating
anything, with any clip that would be left out and why. Once it's scheduled, list the
exact times.
```

## See what's coming up

```
What's on my VDClip calendar between <start date> and <end date>?
Show me how close I am to my daily and monthly posting limits.
```

## Move a post

```
Move my post scheduled for <date> to <new date>.
Keep the caption as is.
```

## Cancel posts (destructive)

```
Show me what's scheduled for <date>.
I want to cancel <describe which>. List exactly what you'll cancel and wait for my
confirmation — I know this can't be undone.
```

## Share a link instead of posting

```
Make project <project_id> shareable and give me the public link.
Tell me first if it's already shared.
```

## See how it's going

```
How did my <platform> account do in the last 30 days compared with the 30 before?
Show me the most viewed posts too.
```

## Full pipeline, one prompt

```
Take this video: <URL> (audio in <language>, it's a <category> video)

1. Quote the credit cost and wait for my approval
2. Clip it into vertical shorts, with the <style name> caption style
3. Show me the top 3 by score
4. Export them
5. Show me the preview to schedule them on <platform>, one a day starting <date>

Stop and check with me at steps 1, 3, and 5. Don't publish anything without my
explicit yes.
```
