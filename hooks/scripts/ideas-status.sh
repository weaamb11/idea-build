#!/usr/bin/env bash
# Prints a short status of open ideas when a session starts in a folder that has ideas/.
# Silent when there is no ideas/ folder, so it costs nothing elsewhere.
dir="${CLAUDE_PROJECT_DIR:-$PWD}/ideas"
[ -d "$dir" ] || exit 0
lines=""
count=0
for brief in "$dir"/*/brief.md; do
  [ -f "$brief" ] || continue
  step=$(grep -m1 '^step:' "$brief" | sed 's/^step:[[:space:]]*//')
  route=$(grep -m1 '^route:' "$brief" | sed 's/^route:[[:space:]]*//')
  case "$step" in done|parked) continue ;; esac
  name=$(basename "$(dirname "$brief")")
  lines="${lines}- ${name}: step ${step:-unknown}, route ${route:-undecided}"$'\n'
  count=$((count+1))
done
[ "$count" -gt 0 ] || exit 0
echo "idea-build: ${count} open idea(s) in ideas/"
printf '%s' "$lines" | head -n 10
echo "Continue one with its next step (Idea, Grill, Size, Map, Specs, Build, Polish)."
