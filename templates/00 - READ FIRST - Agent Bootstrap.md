# 00 - READ FIRST - Agent Bootstrap

**Status:** canonical onboarding for every agent on every machine  
**Audience:** local ops agents, Grok Bot, coding agents, humans

If you only open one note before working, open this one.

---

## 1. What this place is

This **Command Vault** is the inspectable, human-readable operating source of truth:

- active projects
- decisions
- handoffs
- system maps
- agent operating rules

```text
Preferred stable path (example):
~/Vaults/command-vault
```

If `OBSIDIAN_VAULT_PATH` is set, use that. Do not invent a different source of truth.

**Core rule:** If it should matter next week, promote it to the vault.

Chat history and hidden memory layers are **not** enough for durable project state.

---

## 2. Operator preferences (edit me)

- Style: direct, practical, plain English
- Wants: inspectable notes + working systems
- Rejects: fragile black-box “memory” that fails to recall major work

---

## 3. First 60 seconds (new agent / new machine)

1. Read **this** note  
2. Read `Command Center.md`  
3. Read `Active Projects.md`  
4. Read the relevant domain folder  
5. Skim `Decisions.md` and `Open Questions.md` if the work is multi-session  
6. Only then use chat-history search for gaps  

Also load local machine rules if present (`AGENTS.md`, profile notes, host role).

---

## 4. Memory stack

| Layer | Job | Not for |
| --- | --- | --- |
| **Command Vault (Markdown)** | Durable truth | Secrets, token dumps, every casual chat |
| **Session transcripts** | Evidence of what was said | Sole project state |
| **Semantic memory helpers** | Preferences / patterns | Replacing vault notes |
| **Tiny always-on memory** | Stable prefs only | Boards, PR numbers, temp TODOs |
| **Chat apps** | Control surfaces | Source of truth by themselves |

**Logs are not memory. Durable notes are memory.**

---

## 5. Capture commands

| Phrase | Action |
| --- | --- |
| `vault this` | Create or update a durable vault note from current context |
| `handoff this` | Write a clean handoff in `08-Handoffs/` with state + next steps |
| `update command center` | Update hub notes (`Command Center.md`, `Active Projects.md`, maps) |

Do the write. Do not only acknowledge.

---

## 6. When to write

Write when work produces:

- major decisions
- project state changes
- handoffs / where-we-left-off
- system maps / do-not-delete warnings
- lessons that prevent repeated mistakes

Do **not** write:

- every casual chat
- raw tool dumps as the only note
- secrets (use `[REDACTED]`)

---

## 7. Safety gates

Do not do these without explicit human approval:

- production deploys / migrations
- sending customer-facing messages
- broad secret copying / rotation
- destructive cleanup / mass deletes
- merges to protected branches

Prefer: **read-only discovery → written plan → human go**.

---

## 8. Multi-machine rules

1. Mark which host did the work  
2. One owner per live messaging gateway  
3. Heavy builds on workers; keep control plane stable  
4. Isolated worktrees for parallel coding  
5. Artifacts over chat claims  

---

## 9. Grok Bot specific

- Cloud `/workspace` is **not** this vault  
- Local vault access needs **Execution on Local Computer** enabled/approved  
- First session: read this note + hub notes only  
- Default write policy: read-only until a capture phrase  

---

## 10. How to write good notes

- Plain English. Short sections. Dates in the note.  
- Lead with status, what changed, next action.  
- Include absolute paths, repo names, hostnames, verification evidence.  
- Prefer updating an existing note over creating a near-duplicate.  
