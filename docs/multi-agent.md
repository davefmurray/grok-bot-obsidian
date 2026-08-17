# Multi-agent notes (Hermes + Grok Bot)

You can run a local always-on ops agent (example: Hermes) **and** Grok Bot without merging them into one process.

## Split of roles (example)

| Agent | Strength | Typical home |
|---|---|---|
| Local ops agent | Messaging gateways, cron, local tools | Always-on mini |
| Grok Bot | Cloud computer, multi-bot team, computer-use | Grok Bot.app + cloud VM |

## Shared truth

Both should read/write the **same Obsidian vault** (with human rules), instead of each inventing memory.

## Discord peer traffic

If both agents speak in Discord:

- Require real `@mentions` both ways (anti-loop)
- Do **not** use bridges that hard-drop all `author.bot` messages
- Keep bot tokens off shared notes and public git

Reference implementation for the Discord socket half:

https://github.com/davefmurray/grok-bot-discord

## Don’t

- Stand up a second full messaging gateway “just because”
- Paste vault dumps into the channel
- Assume cloud `/workspace` is the vault (it isn’t)
