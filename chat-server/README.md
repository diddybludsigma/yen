# Yen chat server

A small relay for the chat panel in Yen. One file, no dependencies.

## Run it locally

```
node server.js
```

It listens on port 8787 (or `PORT` if set). Check it with `http://localhost:8787/health`.

## Put it on Railway

1. Push this folder to a GitHub repository (it can be the whole repository or a folder inside one).
2. In Railway: **New Project → Deploy from GitHub repo** and pick the repository. If the server is in a sub-folder, set **Settings → Root Directory** to that folder.
3. Railway runs `npm start` by itself. Under **Settings → Networking**, choose **Generate Domain** to get a public address.
4. Put that address in your script:

```lua
Chat = { Url = "https://your-app.up.railway.app", Room = "global" }
```

## Settings (Railway → Variables)

| Variable | What it does |
| --- | --- |
| `CHAT_TOKEN` | If set, requests must carry the same value. Set `Chat.Token` to match. |
| `BLOCKED_WORDS` | Comma-separated words that get starred out. |
| `HISTORY` | Messages kept per room (default 100). New users see the last 30. |

## Worth knowing

- Messages live in memory. A restart or redeploy clears them, and it must run as a single instance.
- Each sender is limited to 5 messages per 10 seconds, and messages to 200 characters.
- Incognito messages are stored and sent out with no name and no user id at all.
- Names and user ids are whatever the client sends, so treat them as labels, not proof of who someone is.
- `CHAT_TOKEN` keeps casual visitors out, but anyone who can read your script can read the token too.
