#!/usr/bin/env bash
# Re-sync AI-DLC assets from an aidlc-workflows checkout into this plugin.
# Usage: scripts/sync-aidlc.sh [path-to-aidlc-workflows]
set -euo pipefail

SRC="${1:-${AIDLC_SRC:-../aidlc-workflows}}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CORE="$SRC/core"
[ -d "$CORE/agents" ] || { echo "error: $CORE/agents not found" >&2; exit 1; }

DST="$ROOT/aidlc-core"
rm -rf "$ROOT/agents" "$DST"
mkdir -p "$ROOT/agents" "$DST"/{stages,protocols,gates,templates,knowledge,tools}

cp "$CORE"/agents/*.md "$ROOT/agents/"
cp -R "$CORE"/aidlc-common/stages/. "$DST/stages/"
cp -R "$CORE"/scopes "$DST/stages/scopes"
cp "$CORE"/aidlc-common/protocols/*.md "$CORE"/aidlc-common/conductor.md "$DST/protocols/"
cp -R "$CORE"/sensors "$DST/gates/sensors"
cp -R "$CORE"/templates/. "$DST/templates/"
cp -R "$CORE"/knowledge/. "$DST/knowledge/"
cp -R "$CORE"/memory "$DST/knowledge/memory"
cp -R "$CORE"/tools/. "$DST/tools/"
cp "$SRC/LICENSE" "$DST/LICENSE"
cp "$ROOT/scripts/gates-README.md" "$DST/gates/README.md"

python3 "$ROOT/scripts/build-index.py" "$ROOT"

{
  echo "source: $(git -C "$SRC" remote get-url origin 2>/dev/null | sed -E "s#https://[^/]*/proxy/#https://#; s#//[^@/]*@#//#" || echo "$SRC")"
  echo "commit: $(git -C "$SRC" rev-parse HEAD 2>/dev/null || echo unknown)"
} > "$DST/SOURCE"
echo "synced from $SRC"
