# Local REST API (optional secondary access)

**Folder/local filesystem remains the primary access path** for Grok Bot on the same Mac.

This doc covers the **optional** [obsidian-local-rest-api](https://github.com/coddingtonbear/obsidian-local-rest-api) community plugin, useful when:

- you need app-mediated access
- you want to route through Obsidian's API instead of direct filesystem reads
- you're prototyping an MCP wrapper or remote agent pattern (advanced)

**The Local REST API is NOT required for on-box Grok Bot access.** Grok Bot's local-computer execution can read/write Markdown files directly via normal filesystem tools when local execution is enabled.

## When to use

Use the community plugin if:

1. You prefer API calls over direct file read/write
2. You're building an MCP server that wraps Obsidian
3. You need operations the filesystem doesn't expose (graph queries, plugin control)

Skip it if you're just pointing a local-computer-enabled Bot at a vault folder — that's simpler and works fine.

## Setup (community plugin)

Install in Obsidian:

1. **Settings → Community plugins → Browse**
2. Search for **"Local REST API"**
3. Install, then enable
4. In **Local REST API** settings:
   - Bind address: `127.0.0.1` (loopback only)
   - Port: commonly `27124` or your choice
   - Generate an API key (copy once)
5. Store the key in your **local environment only**:

   ```bash
   # In .env or shell profile (never commit)
   export OBSIDIAN_API_KEY="your-generated-key-here"
   export OBSIDIAN_HOST="127.0.0.1"
   export OBSIDIAN_PORT="27124"
   ```

## Requirements

- Obsidian desktop must be running
- Plugin enabled in the target vault
- Key stored locally (env/keychain)
- **Never commit the API key to git** (`.gitignore` already blocks `.env`)

## Sample call

```bash
# Example: list all notes (placeholder only)
curl -s "http://${OBSIDIAN_HOST}:${OBSIDIAN_PORT}/" \
  -H "Authorization: Bearer ${OBSIDIAN_API_KEY}"
```

See the [plugin docs](https://github.com/coddingtonbear/obsidian-local-rest-api) for full API reference (create, read, update, search, etc.).

## MCP wrapper note

If you build an MCP server wrapping this plugin:

- Run the MCP server **on the same machine as Obsidian**
- Do **not** tunnel a private vault over the network
- Key in the MCP server's environment, not committed to the MCP repo
- Treat it like you would treat filesystem access — fail-closed, no PII exfiltration

## Limits

- Plugin must be running (if Obsidian is closed, API calls fail)
- Local bind only (don't expose `0.0.0.0` for a private vault)
- Filesystem read/write is still simpler for most local-computer Bot workflows

## Security checklist

- [ ] Key in `.env`, never committed
- [ ] Bind `127.0.0.1`, not `0.0.0.0`
- [ ] Obsidian vault contains no secrets (same as filesystem rule)
- [ ] No public git repo paste of real keys
- [ ] Rotate the key if it leaks

---

**Primary path:** point Grok Bot at the vault folder when local-computer execution is enabled.  
**Secondary path:** this plugin, when you need app-mediated or MCP-wrapped access.
