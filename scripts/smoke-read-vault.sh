#!/usr/bin/env bash
# Smoke-read: show bootstrap headings only (no private bodies).
set -euo pipefail

VAULT=${1:-"${OBSIDIAN_VAULT_PATH:-$HOME/Vaults/command-vault}"}
BOOT="$VAULT/00 - READ FIRST - Agent Bootstrap.md"

if [[ ! -f "$BOOT" ]]; then
  echo "FAIL: missing $BOOT" >&2
  exit 1
fi

echo "FILE=$BOOT"
echo "BYTES=$(wc -c < "$BOOT" | tr -d ' ')"
echo
echo "HEADINGS:"
# markdown headings only
grep -E '^#{1,3} ' "$BOOT" | head -40
echo
echo "PASS: bootstrap headings readable"
