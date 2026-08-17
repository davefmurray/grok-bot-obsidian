# Vault layout that scales for agents

Keep it boring. Prefer plain English titles.

## Suggested top level

```text
00 - READ FIRST - Agent Bootstrap.md
Command Center.md
Active Projects.md
Decisions.md
Open Questions.md
Channels and Memory.md          # optional

00-Inbox/
03-Domain-A/                    # e.g. ops, finance, product — your names
04-Systems/
05-Agents/
06-Projects/
08-Handoffs/
09-References/
99-Temp/
.obsidian/                      # app config — usually don't hand-edit blindly
```

## What each hub note does

| Note | Job |
|---|---|
| `00 - READ FIRST…` | Canonical onboarding for every agent |
| `Command Center` | Top links + current posture |
| `Active Projects` | Living board |
| `Decisions` | Decision log (date, choice, why) |
| `Open Questions` | Unresolved items |
| `08-Handoffs/` | Session/project “where we left off” |

## Naming rules

- Dates in notes that are time-bound: `2026-08-17 Topic.md`
- Prefer updating an existing note over near-duplicates
- Use wikilinks when helpful: `[[Active Projects]]`
- Temp junk goes in `99-Temp/` and gets promoted or deleted

## Agent write destinations

| Human said | Agent writes |
|---|---|
| `vault this` | Best existing note, else new dated note in the right folder |
| `handoff this` | `08-Handoffs/YYYY-MM-DD short-title.md` |
| `update command center` | Hub notes only |

## Multi-machine fleets

If you have more than one Mac:

1. Mark **which host** did the work in handoffs  
2. One messaging gateway owner (avoid duplicate always-on bridges)  
3. Heavy builds on workers; control plane stays stable  
4. Do not blindly copy production `.env` files between machines  

## Git optional

Some teams git-sync a *sanitized* subset. If you do:

- never commit secrets
- consider a private remote
- keep a clean public template separate from the real vault (this repo is the template)
