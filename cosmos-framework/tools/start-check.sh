#!/usr/bin/env bash
# start-check.sh -- the start check (INIT step 10). Reports; decides nothing.
#
# Reports:
#   - the time now, read by this script;
#   - the last cleanup: the newest commit whose subject starts "CLEANUP:" (CLEANUP.md), and how many
#     days ago it was;
#   - each file read at start: its lines and rough size in tokens now, and at the last cleanup;
#   - framework files that differ from the release's fingerprints (cosmos-framework/FINGERPRINTS).
#
# Usage:   bash cosmos-framework/tools/start-check.sh [project-root]
# The project root defaults to two folders above this script.
# Tokens are estimated as characters / 4: a guide, not a measurement.

set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="${1:-$(cd "$here/../.." && pwd)}"
fw="$root/cosmos-framework"

echo "Start check, $(date '+%Y-%m-%d %H:%M %Z') (clock read by this script)"

# The files a session reads at start.
start_files=(
  AGENTS.md CLAUDE.md GEMINI.md
  cosmos-framework/INIT.md cosmos-framework/WORKING-RULES.md cosmos-framework/COMMANDS.md
  cosmos-framework/COORDINATION.md
  docs/project/settings/PROJECT.md docs/project/settings/PREFERENCES.md
  docs/project/work/CURRENT_CONTEXT.md docs/project/work/THOUGHT_TREE.md
  docs/project/work/OPEN_POINTS.md docs/project/work/ACTIVE_WORK.md
)
for f in "$root"/docs/project/framework-patches/*.md "$root"/docs/project/work/briefs/*.md; do
  [ -f "$f" ] && start_files+=("${f#"$root"/}")
done

# The last cleanup, by its commit.
in_git=0
git -C "$root" rev-parse --git-dir >/dev/null 2>&1 && in_git=1
cleanup_sha=""
if [ "$in_git" = 1 ]; then
  line="$(git --no-optional-locks -C "$root" log --format='%h|%ct|%ci|%s' 2>/dev/null | grep -m1 -E '^[^|]*\|[^|]*\|[^|]*\|CLEANUP:')"
  if [ -n "$line" ]; then
    cleanup_sha="${line%%|*}"
    rest="${line#*|}"; when_epoch="${rest%%|*}"; rest="${rest#*|}"; when_text="${rest%%|*}"
    days=$(( ( $(date +%s) - when_epoch ) / 86400 ))
    echo "Last cleanup: $when_text ($cleanup_sha), $days days ago"
    [ "$days" -ge 3 ] && echo "  3 days or more: say in your first reply whether a cleanup would help. Only CLEANUP runs one."
  else
    echo "Last cleanup: none found (no commit subject starts \"CLEANUP:\")."
  fi
else
  echo "Last cleanup: unknown -- this project is not a git repository."
fi

# Sizes now, and at the last cleanup.
echo
printf '%-45s %10s %14s %16s\n' "File" "Lines now" "Tokens now (~)" "At cleanup (~)"
total_now=0; total_then=0
for path in "${start_files[@]}"; do
  full="$root/$path"
  if [ ! -f "$full" ]; then
    printf '%-45s %10s\n' "$path" "missing"
    continue
  fi
  lines=$(wc -l < "$full" | tr -d ' ')
  chars=$(wc -c < "$full" | tr -d ' ')
  tokens=$(( chars / 4 )); total_now=$(( total_now + tokens ))
  was="-"
  if [ -n "$cleanup_sha" ]; then
    if git --no-optional-locks -C "$root" cat-file -e "$cleanup_sha:$path" 2>/dev/null; then
      old_chars=$(git --no-optional-locks -C "$root" show "$cleanup_sha:$path" | wc -c | tr -d ' ')
      was=$(( old_chars / 4 )); total_then=$(( total_then + was ))
    else
      was="new since"
    fi
  fi
  printf '%-45s %10s %14s %16s\n' "$path" "$lines" "$tokens" "$was"
done
if [ -n "$cleanup_sha" ]; then then_total="$total_then"; else then_total="-"; fi
printf '%-45s %10s %14s %16s\n' "Total" "" "$total_now" "$then_total"

# Framework files against the release's fingerprints (decision: fingerprints ship with each release).
echo
list="$fw/FINGERPRINTS"
if [ ! -f "$list" ]; then
  echo "Fingerprints: no FINGERPRINTS file in cosmos-framework/, so edits to the framework cannot be detected."
else
  changed=0
  while IFS= read -r entry; do
    case "$entry" in ''|'#'*) continue ;; esac
    want="${entry%% *}"; rel="${entry#*  }"
    file="$fw/$rel"
    if [ ! -f "$file" ]; then
      echo "  missing from the framework: $rel"; changed=$((changed + 1)); continue
    fi
    got=$(tr -d '\r' < "$file" | sha256sum | cut -d' ' -f1)
    if [ "$got" != "$want" ]; then
      echo "  changed since the release: $rel"; changed=$((changed + 1))
    fi
  done < "$list"
  if [ "$changed" -eq 0 ]; then
    echo "Fingerprints: every framework file matches the release."
  else
    echo "Fingerprints: $changed framework file(s) differ. Say so in your first reply, and offer to turn"
    echo "  each edit into a patch (guides/PATCHES.md) and restore the original."
  fi
fi

echo
echo "This check decides nothing. Mention anything it flags in your first reply."
