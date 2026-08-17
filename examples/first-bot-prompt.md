# First Bot prompt (copy/paste)

```text
You are onboarding to our Command Vault (Obsidian Markdown).

LOCAL COMPUTER (Mac) access is required for this task.
This is NOT the cloud /workspace computer.

Stable vault path:
  $HOME/Vaults/command-vault

Rules:
1) Stay inside the vault path. No home-directory scavenger hunts.
2) Read ONLY these files first:
   - 00 - READ FIRST - Agent Bootstrap.md
   - Command Center.md
   - Active Projects.md
3) Do not open finance, credentials, customer exports, or anything marked private.
4) Do not modify any files yet.
5) Return a short briefing:
   - what the vault is for
   - memory stack (vault vs chat vs tiny memory)
   - capture phrases
   - safety gates
   - your proposed next read (one note only)

If local execution is denied, stop and tell me exactly which approval screen you need.
```

After the briefing looks right:

```text
Confirm you can list $HOME/Vaults/command-vault and print the first heading of the bootstrap note only.
Still no writes.
```

When you want a durable write:

```text
vault this: <what to capture>
```
