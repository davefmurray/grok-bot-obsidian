#!/usr/bin/env bash
# Verify a vault path is readable. Prints structure only — not note bodies.
set -euo pipefail

VAULT=${1:-"${OBSIDIAN_VAULT_PATH:-$HOME/Vaults/command-vault}"}

echo "VAULT=$VAULT"

if [[ ! -e "$VAULT" ]]; then
  echo "FAIL: path does not exist"
  exit 1
fi

if [[ -L "$VAULT" ]]; then
  echo "SYMLINK -> $(readlink "$VAULT")"
fi

if [[ ! -d "$VAULT" ]]; then
  echo "FAIL: not a directory"
  exit 1
fi

if [[ ! -r "$VAULT" ]]; then
  echo "FAIL: not readable"
  exit 1
fi

echo "OK readable directory"
echo
echo "TOP LEVEL (names only):"
ls -1 "$VAULT" | head -80

echo
BOOT=""
for cand in \
  "00 - READ FIRST - Agent Bootstrap.md" \
  "00-READ-FIRST-Agent-Bootstrap.md" \
  "README.md"
do
  if [[ -f "$VAULT/$cand" ]]; then
    BOOT=$cand
    break
  fi
done

if [[ -n "$BOOT" ]]; then
  echo "BOOTSTRAP_FOUND=$BOOT"
else
  echo "WARN: no bootstrap note found (copy templates/)"
fi

if command -v obsidian >/dev/null 2>&1; then
  echo
  echo "OBSIDIAN_CLI=$(command -v obsidian)"
  # may fail if app not running / cli disabled — non-fatal
  obsidian version 2>/dev/null || echo "obsidian version: unavailable"
else
  echo
  echo "OBSIDIAN_CLI=not_installed (optional)"
fi

echo
echo "PASS: basic access checks"
