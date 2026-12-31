# Connection, permissions and missing tools

VDClip answers at `https://mcp.vdclip.com/mcp`. The user signs in with their VDClip account
through the app's own sign-in screen, and no API key is needed. Never ask for a password, a
token or an API key in the chat, and never write one to a file.

## The skill is installed but there are no VDClip tools

The Claude Code and Codex plugins bring the connector with them. In Codex, it loads in a new
session, not in the current one. Any other install needs it added by hand:

- **Claude.ai and Cowork:** the user adds the address above as a custom connector.
- **Apps with an MCP configuration file:**

```json
{
  "mcpServers": {
    "vdclip": { "type": "http", "url": "https://mcp.vdclip.com/mcp" }
  }
}
```

Install commands for each app: <https://github.com/vdclip/vdclip-skills#install>.

## Permissions

The user approves the permissions when connecting. Permission to publish is separate, and off
until they turn it on. The tools behind a permission that was not granted are not in the tool
list.

- A posting tool is missing: ask the user to reconnect VDClip and allow publishing.
- `get_capabilities` returns the permissions granted and the limits of the plan.

## A tool is missing for another reason

The connector offers each app only what works there. This is not an error:

- **Import tools:** each app has its own ([files.md](files.md)).
- **`publish_clip`:** the previous name of `publish_post`, which some apps still list.
- **`list_generation_models`:** VDClip has a different address for Claude's connector directory,
  and that one does not create images, video or audio with AI. If this tool is not in your
  list, do not offer it.

## Social networks

They are connected in VDClip, at <https://app.vdclip.com>, not in the chat. An account with
`needs_reauth: true` has to be reconnected there.
