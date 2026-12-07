#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "usage: scripts/sync-plugins.sh [--check] [plugin-repo-dir ...]" >&2
  echo "Copies skills/ into each plugin repo's skills/ (default: ../mcp and ../grok-plugin next to this repo)." >&2
  echo "--check only reports which copies differ, and exits 1 if any do." >&2
  exit 2
}

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CHECK=0
TARGETS=()
for arg in "$@"; do
  case "$arg" in
    --check) CHECK=1 ;;
    -h | --help) usage ;;
    -*) usage ;;
    *) TARGETS+=("$arg") ;;
  esac
done
[ ${#TARGETS[@]} -gt 0 ] || TARGETS=("$ROOT/../mcp" "$ROOT/../grok-plugin")

stale=0
for dir in "${TARGETS[@]}"; do
  [ -d "$dir/.git" ] || { echo "$dir is not a plugin repo checkout" >&2; exit 2; }
  name="$(basename "$(cd "$dir" && pwd)")"
  if diff -rq "$ROOT/skills" "$dir/skills" >/dev/null 2>&1; then
    echo "$name: skills match"
    continue
  fi
  if [ "$CHECK" -eq 1 ]; then
    echo "$name: skills differ"
    stale=1
    continue
  fi
  rsync -a --delete "$ROOT/skills/" "$dir/skills/"
  echo "$name: skills copied, commit and push them from $dir"
  if [ -f "$dir/.grok-plugin/plugin.json" ]; then
    echo "$name: raise \"version\" in .grok-plugin/plugin.json too; the Grok marketplace only moves its pin when the version changes"
  fi
done
exit "$stale"
