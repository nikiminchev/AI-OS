#!/usr/bin/env bash
# install.sh — install the AI-OS prototype for the current user.
# Fail-closed: every requirement is checked before anything is written.
#
# Usage: ./install.sh [target-dir]   (default: $AIOS_DIR or ~/aios)
set -euo pipefail

say() { echo "install: $*"; }
die() { echo "install: $*" >&2; exit 1; }

SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${1:-${AIOS_DIR:-$HOME/aios}}"

# --- requirements (fail-closed) ---
command -v bash      >/dev/null || die "bash not found"
command -v jq        >/dev/null || die "jq not found (on Fedora: sudo dnf install jq)"
command -v sha256sum >/dev/null || die "sha256sum not found (coreutils)"

for s in aios-record aios-verify aios-export aios-get aios-list aios-dialog aios-thunar-record; do
  [ -f "$SRC/$s" ] || die "missing $s next to install.sh (run from the repository's prototype/)"
done

# --- target ---
mkdir -p "$DEST" "$DEST/chain" "$DEST/blobs"
touch "$DEST/rejections.log" "$DEST/export-permits.log"

for s in aios-record aios-verify aios-export aios-get aios-list aios-dialog aios-thunar-record; do
  cp "$SRC/$s" "$DEST/$s"
  chmod +x "$DEST/$s"
done

say "installed to $DEST"

# --- verify what exists (a pre-existing chain is verified; a fresh one is noted) ---
if compgen -G "$DEST/chain/[0-9]*-*.json" >/dev/null; then
  AIOS_DIR="$DEST" "$DEST/aios-verify" && say "existing chain verified"
else
  say "fresh install (no chain yet) — record your first artifact:"
  say "  \"$DEST/aios-record\" a \"Genesis artifact\" \"origin\" <<<\"Chain starts here.\""
fi

# --- optional: local Mistral model (never a hard requirement) ---
command -v ollama >/dev/null || say "optional: install Ollama and 'ollama pull mistral' for a local (offline) Mistral model as dialog origin"

say "done"
