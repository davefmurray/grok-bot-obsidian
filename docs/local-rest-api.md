# Optional: Obsidian Local REST API

**Status:** optional secondary path  
**Primary path for Grok Bot on a local Mac:** folder mode (filesystem + local-exec) — see [local-computer-access.md](./local-computer-access.md)

## When you might want REST

Use the community **Local REST API** plugin (or similar) only if:

- an MCP/tool host speaks HTTP better than raw files, or
- you want structured note operations while Obsidian is open

You do **not** need REST for:

- Grok Bot local-exec reading/writing Markdown under `VAULT_PATH`
- plain `cat` / editor / git workflows
- the templates and scripts in this repo

## Rules if you enable it

1. Bind to **localhost only** (never expose to LAN/WAN)
2. Put the API key in **env** (`.env`), never in the vault or git
3. Obsidian desktop must be **running** for the plugin to answer
4. Prefer read-only tokens/scopes while testing
5. Treat REST as a convenience layer over the same folder — the folder remains source of truth

## Env placeholders

See repo-root `.env.example`:

```bash
VAULT_PATH=
OBSIDIAN_VAULT_PATH=
# OBSIDIAN_REST_URL=http://127.0.0.1:27123
# OBSIDIAN_REST_API_KEY=
```

## Minimal curl shape (illustrative)

Exact routes depend on the plugin version — check the plugin’s own docs. Pattern only:

```bash
# example shape — confirm path/headers against your plugin
curl -sS \
  -H "Authorization: Bearer $OBSIDIAN_REST_API_KEY" \
  "$OBSIDIAN_REST_URL/vault/" 
```

If curl fails, fall back to folder mode. Do not block ops on REST.

## Not required on-box

A working Grok Bot + vault setup on macOS is complete when:

1. Local execution is approved  
2. `VAULT_PATH` / symlink resolves  
3. Bootstrap note is readable  

REST is a bonus lane, not a gate.
