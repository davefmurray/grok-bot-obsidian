# Security for vault-using agents

## Never put in the vault

- API keys, bot tokens, refresh tokens
- Password manager exports
- Full account numbers, SSNs, medical detail
- Raw customer payment dumps
- Private keys / `.pem` files

Use `[REDACTED]` when a durable note must mention that a secret exists.

## Least privilege for Grok Bot

1. Local execution: start at **Ask every time**  
2. First tasks: read bootstrap only  
3. Narrow folder scope in the prompt (`VAULT=...`, do not scan `$HOME`)  
4. Writes require explicit human capture phrases  
5. Cloud computer credentials are shared across all your Bots — treat them as shared  

## Prompt firewall (copy into Bot instructions)

```text
Vault access rules:
- Work only under $VAULT unless explicitly told otherwise
- No recursive home-directory scans
- No reading .env, keychains, SSH keys, browser cookie DBs
- No exfiltrating note bodies into public git/issues/chat beyond what the human asked to publish
- Summarize private ops; don't paste raw PII into public channels
- Ops vault (Markdown/Obsidian) ≠ Grok home scratch memory ≠ session logs — do not collapse those trees
```

## Public repos vs private vaults

| Artifact | Public OK? |
|---|---|
| This how-to repo | Yes |
| Sanitized templates | Yes |
| Architecture diagrams without tokens | Yes |
| Real vault contents | No (unless you intentionally open-source a clean subset) |
| Screenshots of private Discord | Usually no |

## Incident response

If a secret lands in a note or chat:

1. Rotate the secret  
2. Scrub the note  
3. Check backups / git history  
4. Tighten Bot instructions and local-exec policy  
