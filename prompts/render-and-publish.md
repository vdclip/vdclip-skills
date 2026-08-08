# Rendering & publishing

## Post one clip now

```
Post clip <clip_id> to <platform>.

Caption: "<your caption>"

Show me my connected accounts first, and confirm the destination and caption with me
before anything goes out.
```

## Schedule one clip

```
Schedule clip <clip_id> to <platform> for <date and time>, in <your timezone>.
Caption: "<your caption>"
Confirm with me before scheduling.
```

## Spread a batch over the week

```
Schedule my top <N> clips from project <project_id> across <platform>.

Start <date>, one post every <2h|4h|12h|1d|2d|1w>, timezone <IANA timezone>.

Check my plan's daily and monthly limits first. Show me the resolved schedule before
creating anything, and tell me if any clip gets skipped and why.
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

## Full pipeline, one prompt

```
Take this video: <URL> (audio in <language>, it's a <category> video)

1. Quote the credit cost and wait for my approval
2. Clip it into vertical shorts
3. Show me the top 3 by score
4. Add captions in the <preset> style to those 3
5. Render them
6. Show me a schedule to post across <platform> over the next week

Stop and check with me at steps 1, 3, and 6. Don't publish anything without my
explicit yes.
```
