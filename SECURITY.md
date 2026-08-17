# Security

## Never commit

- Obsidian Sync / account tokens
- API keys, bot tokens, OAuth refresh tokens
- `.env` files with real values
- Customer PII, payroll, bank, medical detail
- Private vault contents
- Screenshots that show secrets or private channel IDs you care about

This repo ships **templates and docs only**.

## Local computer risk (Grok Bot)

Grok Bot’s cloud computer is separate from your Mac.

Local execution is controlled in:

**Settings → General → Agent → Execution on Local Computer**

Defaults to ask-every-time. Prefer:

1. Read-only tasks first  
2. Narrow always-allow rules later  
3. Never “allow everything”

All Bots on one account share one cloud computer. Do not treat Bot names as a security boundary for credentials placed on that computer.

Official reference: https://docs.x.ai/grok-bot/approvals-security-and-privacy

## Vault hygiene

- Prefer `[REDACTED]` for sensitive identifiers in durable notes
- Keep production secrets in a password manager / env files outside the vault
- If a note was polluted with a secret: rotate the secret, scrub the note, check git history

## Reporting

If you find a security issue in the **scripts/docs** of this repository, open a private report with the maintainer. Do not paste live tokens into public issues.
