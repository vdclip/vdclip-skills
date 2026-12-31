# Read a clip's timed text

`get_transcript({ result_id, cursor? })` returns the captions and on-screen text already in
the clip, as `segments` with `text`, `startSeconds` and `endSeconds`. Pass `next_cursor` back
as `cursor` for the next page.

It does not transcribe. A clip with no captions says so in words. To get captions, create a
project with `type: "captions"` ([create-clips.md](create-clips.md)).

Good uses:

- "What does this clip say?" Read it back, grouped, with times.
- "Where does it talk about the launch?" Give the time range.
- "Write a title and caption for it." Use what is actually said.

Quote the text, not the raw data. Give times like `12.4s to 15.1s`. Read more pages only when
they are needed. To cut the clip at those times, send the user to the editor
([editing.md](editing.md)).
