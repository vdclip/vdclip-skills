# Create an image, video or audio from a prompt

Only when `list_generation_models` is in your tool list. Without it, this connection does not
create media with AI: say so, and do not offer it.

`create_project` with `type` `ai_image`, `ai_video` or `ai_audio` spends credits, in two steps:

1. Call it **without** `confirmation_token`. Nothing is created or charged. It returns the
   cost and the balance in `estimate`, and a token.
2. Show the cost. Only after the user approves, call again with **the same arguments** plus
   the token.

In a chat that shows screens, the VDClip screen follows the creation to the result. Poll
`get_project_status` only if no screen appeared, or if you are going to post the result.

## Options

| Field | Use |
| --- | --- |
| `prompt` | Required. What to create, in any language |
| `model_id` | From `list_generation_models`. Omit for the recommended one |
| `aspect_ratio`, `resolution` | Must be one the model accepts |
| `duration_seconds` | `ai_video` only |
| `outputs` | How many results, 1 to 4 |
| `voice_id`, `voice_language` | `ai_audio` only |

Call `list_generation_models` when the user wants a specific model, ratio, resolution,
duration or voice. For audio, a model with `supports_voice` reads the text aloud, and one
without it makes music from a description.

## Results

`list_clips` returns each result with `download_url`, valid for about 2 hours. Call it again
for a new link. These results need no export. Pass the `clip_id` in `media_ids` of
`publish_post` to post an image or a video.

## Not available here

An existing image cannot be edited from the chat, and a new image is not a substitute. Send
the user to the VDClip page to
[remove the background](https://app.vdclip.com/tools/remove-background),
[increase the resolution](https://app.vdclip.com/tools/upscale) or
[resize](https://app.vdclip.com/tools/resize).
