# Split sources of truth (do not collapse these)

Agents fail when they mash every “memory” into one bucket. Keep these **separate**:

| Layer | What it is | Durable ops? | Example location |
|---|---|---|---|
| **Ops vault** | Human-readable Markdown decisions, projects, handoffs | **Yes — primary** | `$VAULT_PATH` / Obsidian vault |
| **Session / transcript logs** | What was said in a chat run | Evidence only | Agent session DB / log store |
| **Semantic memory helpers** | Preferences, patterns, fuzzy recall | Hints only | Product memory layers |
| **Tiny always-on memory** | Short standing prefs | Tiny only | Agent profile memory |
| **Grok home scratch** | Grok Bot cloud `/workspace` files, local Grok caches, Bot-private scratch | **No — not the ops vault** | Cloud computer + Grok app data |
| **Secrets** | Tokens, keys | Never in notes | env / keychain |

## Hard labels

### Ops vault = Command Vault
- Inspectable Markdown
- Survives new sessions and new Bots
- Updated on `vault this` / `handoff this` / `update command center`

### Grok home scratch ≠ ops vault
Grok Bot also has:

- a **cloud computer** workspace (`/workspace`) shared by your Bots
- **local app data** under the Grok Bot install / `~/.grokbot` style paths
- per-Bot conversational memory inside the product

Those are useful work surfaces. They are **not** the company/ops ledger.

If a decision should matter next week, copy the durable part into the **ops vault** — do not leave it only in Grok scratch, chat, or `/workspace`.

### Session logs ≠ vault
Transcripts prove what was said. They rot, compress, and fork per channel. Do not treat them as the project board.

### Semantic / always-on memory ≠ vault
Good for “prefers concise” — bad for “loan decision on date X” or “protected system list.”

## Promotion rule

```text
chat / scratch / cloud workspace  →  (human or capture phrase)  →  ops vault
```

Never the reverse as the only copy of a major decision.

## Prompt blurb (paste into Bot instructions)

```text
Split-SoT:
- Ops vault ($VAULT_PATH) = durable truth
- Grok /workspace + Grok home scratch = temporary work surface, not the ledger
- Session logs = evidence
- Do not claim the vault is updated unless a Markdown note was actually written under $VAULT_PATH
```
