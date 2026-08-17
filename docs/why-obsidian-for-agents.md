# Why Obsidian (Markdown) for agents

## The failure mode

Agents are great at *talking*. They are bad at being the system of record.

Typical failure:

1. Decision happens in chat  
2. Nobody writes it down  
3. New session / new Bot / context compression  
4. Team re-litigates the same decision  

Hidden vector DBs and “memory products” often claim recall and then miss the one thing that mattered.

## What works

A vault is:

- a folder of `.md` files
- readable by humans in Obsidian
- readable by agents with ordinary filesystem tools
- diffable, backup-able, grep-able
- boring on purpose

## Layering (recommended)

| Layer | Job |
|---|---|
| **Vault** | Durable ops truth: projects, decisions, handoffs, maps, rules (Markdown/Obsidian on your Mac) |
| **Chat** | Steering, questions, short-lived coordination |
| **Session logs** | Evidence of what was said (transcript archive) |
| **Semantic memory** | Experimental vector recall (separate from the vault) |
| **Grok home scratch** | Cloud `/workspace` notes — NOT the ops vault |
| **Tiny always-on memory** | Stable preferences only |
| **Secrets store** | Tokens/keys — never the vault |

**Logs are not memory. Durable notes are memory.**

The ops vault (Markdown/Obsidian) ≠ session logs ≠ semantic memory ≠ chat. Grok's home scratch memory (experimental notes under the Grok home dir / cloud `/workspace` memory tree) is **NOT** the ops vault. Do not collapse those trees.

## Capture phrases (human → agent)

Teach every agent the same three phrases:

| Phrase | Action |
|---|---|
| `vault this` | Write or update a durable note from the current context |
| `handoff this` | Write a clean handoff with state + next steps |
| `update command center` | Refresh the top board / hub notes |

## Agent rules that prevent chaos

1. Read bootstrap before inventing structure  
2. Prefer updating an existing note over spawning twins  
3. Mark which host did the work  
4. Artifacts over vibes (paths, commits, test output)  
5. No secrets in Markdown unless the human explicitly requires it  

## What Obsidian adds (optional)

You can succeed with plain Markdown + any editor.

Obsidian is useful because:

- local-first vault UX
- wikilinks / graph for humans
- desktop app + optional CLI
- plugins *if* you want them (not required for this pattern)

Agents should treat the vault as **files first**, app second.
