#!/usr/bin/env bash
# Create or refresh a stable vault symlink for agents.
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 /absolute/path/to/Your Vault [link_name]" >&2
  echo "Default link: \$HOME/Vaults/command-vault" >&2
  exit 2
fi

TARGET=$1
LINK_NAME=${2:-command-vault}
LINK_DIR=${VAULTS_DIR:-"$HOME/Vaults"}
LINK_PATH="$LINK_DIR/$LINK_NAME"

if [[ ! -d "$TARGET" ]]; then
  echo "ERROR: target is not a directory: $TARGET" >&2
  exit 1
fi

mkdir -p "$LINK_DIR"
ln -sfn "$TARGET" "$LINK_PATH"

echo "OK  link: $LINK_PATH"
echo " -> target: $(readlink "$LINK_PATH")"
ls -la "$LINK_PATH" | head -20
