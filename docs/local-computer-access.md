# Grok Bot → local Obsidian vault

## Two computers (do not mix them up)

| Computer | Where | Default path | Survives laptop close? |
|---|---|---|---|
| **Agent Computer (cloud)** | xAI/Cursor VM | `/workspace` | Yes |
| **Local computer** | Your Mac/Windows | your home dir / vault path | Only while machine + app policy allow |

Official: [Use the computer and apps](https://docs.x.ai/grok-bot/computer-and-apps)

> “Your local computer is separate… A Bot only runs commands on your local computer when that capability is enabled and you approve it under your local-computer policy.”

## Enable local execution

In **Grok Bot** desktop:

1. Open **Settings → General → Agent → Execution on Local Computer**
2. Choose:
   - **Ask every time** — best default while learning
   - **Always allowed** — only after you trust the workflow
   - **Never allowed** — cloud-only
3. Keep the desktop app running so the **local-exec daemon** can serve requests

On macOS, a healthy install typically shows:

- `/Applications/Grok Bot.app` running
- a child process for `local-exec-daemon`
- `~/.grokbot/local-exec-daemon.json` with a live pid (implementation detail; may change)

## macOS permissions

If local reads fail on protected folders:

1. **System Settings → Privacy & Security**
2. Review **Files and Folders** / **Full Disk Access** for **Grok Bot**
3. Prefer placing the vault in a normal user-owned directory the app can read without FDA when possible

You usually do **not** need Full Disk Access if the vault lives under the same user home and is not inside special TCC-protected locations.

## Stable path pattern

Avoid making agents type long paths with spaces every time:

```bash
mkdir -p "$HOME/Vaults"
ln -sfn "/absolute/path/to/Your Vault" "$HOME/Vaults/command-vault"
```

Tell the Bot:

```text
VAULT=~/Vaults/command-vault
```

Optional env for other tools on the same machine:

```bash
export OBSIDIAN_VAULT_PATH="$HOME/Vaults/command-vault"
```

## Obsidian CLI (optional)

If desktop Obsidian CLI is enabled:

```bash
obsidian version
obsidian vault
```

Useful for humans and for agents that prefer structured commands.  
Filesystem read/write of Markdown is enough for the core pattern.

## First read policy (recommended)

On first contact, allow the Bot to read **only**:

1. `00 - READ FIRST - Agent Bootstrap.md`
2. `Command Center.md` (or your hub note)
3. `Active Projects.md`

Block until asked:

- finance folders
- credentials
- customer exports
- anything labeled private / restricted

## Write policy

Default: **read-only**.

Writes only when the human says:

- `vault this`
- `handoff this`
- `update command center`
- or an explicit “create/update note X”

## Verify without leaking contents

```bash
./scripts/verify-local-access.sh "$HOME/Vaults/command-vault"
./scripts/smoke-read-vault.sh "$HOME/Vaults/command-vault"
```

## Common failures

| Symptom | Likely cause |
|---|---|
| Bot only sees `/workspace` | Local execution disabled or denied |
| Permission denied on vault | Path wrong, symlink broken, or macOS TCC |
| Bot invents a new notes system | Bootstrap not read |
| Secrets appear in notes | Missing security rules / no review |
| Daemon stale after sleep | Relaunch Grok Bot.app; re-approve if prompted |

Community signal (daemon flakes after idle): search Cursor forum for `local-exec-daemon` macOS threads — recover by quitting leftover processes and relaunching the app.
