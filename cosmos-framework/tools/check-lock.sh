#!/usr/bin/env bash
# check-lock.sh -- reads ACTIVE_WORK.md and says whether someone else holds the lock (COORDINATION.md).
#
# Usage:   bash cosmos-framework/tools/check-lock.sh [--me "<your identity>"] [--path <ACTIVE_WORK.md>]
# Exit 0:  nobody holds the lock, or (with --me) the only holder is you: safe to write.
# Exit 1:  someone else holds it, or the file cannot be read: do not change locked files or commit.
#
# Only the "## Primary writer" block decides.
# "No active writer" written anywhere else in the file -- in notes, say -- is ignored.
# --me is compared with the Agent: line character for character. Without it, your own lock reads as held.
# Writers on separate files declare themselves in free text under "Notes for other agents"; this
# script does not read that section.
# Tests: tools/tests/run-check-lock-tests.sh

set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
me=""
path="$here/../../docs/project/work/ACTIVE_WORK.md"
while [ $# -gt 0 ]; do
  case "$1" in
    --me) me="${2-}"; shift 2 ;;
    --path) path="${2-}"; shift 2 ;;
    *) echo "Unknown argument: $1"; exit 1 ;;
  esac
done

if [ ! -r "$path" ]; then
  echo "Cannot read $path, so the lock cannot be read. Treat it as held."
  exit 1
fi
content="$(tr -d '\r' < "$path")"

# The lines under the first "## <heading>", up to the next "# " or "## " heading. Prints nothing and
# returns 1 when there is no such heading.
block() {
  printf '%s\n' "$content" | awk -v h="## $1" '
    found && /^##? / { exit }
    found { print }
    !found { line=$0; sub(/[ \t]+$/, "", line); sub(/^[ \t]+/, "", line); if (line == h) found=1 }
    END { exit found ? 0 : 1 }'
}

# The value of the first "Name: value" line in a block, trimmed.
field() {
  printf '%s\n' "$1" | awk -v n="$2" '
    { line=$0; sub(/^[ \t]+/, "", line)
      if (index(line, n) == 1) { rest=substr(line, length(n)+1); sub(/^[ \t]*/, "", rest)
        if (substr(rest,1,1) == ":") { v=substr(rest,2); sub(/^[ \t]+/, "", v); sub(/[ \t]+$/, "", v); print v; exit } } }'
}

if ! primary="$(block 'Primary writer')"; then
  # A released file may be only "No active writer." under "# Active work", with no sections.
  preamble="$(printf '%s\n' "$content" | awk '/^## /{exit} {print}')"
  if printf '%s' "$preamble" | grep -q 'No active writer'; then
    echo "No active writer. Safe to proceed."
    exit 0
  fi
  echo "No '## Primary writer' block in $path, so the lock cannot be read. Treat it as held, and read the file."
  exit 1
fi

holders=()
roles=()
agent="$(field "$primary" Agent)"
status="$(field "$primary" Status)"
case "$agent" in
  ''|none|-)
    if [ -z "$agent" ] && ! printf '%s' "$primary" | grep -q 'No active writer'; then
      echo "The '## Primary writer' block names nobody and does not say 'No active writer'. Treat the lock as held, and read the file."
      exit 1
    fi ;;
  *) holders+=("$agent"); roles+=("Primary, status ${status:-unknown}") ;;
esac

others=0
for i in "${!holders[@]}"; do
  if [ -n "$me" ] && [ "${holders[$i]}" = "$me" ]; then continue; fi
  echo "Active writer (${roles[$i]}): ${holders[$i]}"
  others=$((others + 1))
done

if [ "$others" -eq 0 ]; then
  if [ "${#holders[@]}" -eq 0 ]; then
    echo "No active writer. Safe to proceed."
  else
    echo "The lock is yours ($me). Safe to proceed with the files it lists."
  fi
  echo "Writers on separate files are listed under 'Notes for other agents'; this check does not read them."
  exit 0
fi

[ -n "$me" ] && echo "That is not you ($me)."
echo "Do not change the locked files or commit."
echo
echo "## Primary writer"
printf '%s\n' "$primary"
if files="$(block 'Files locked')"; then
  echo "## Files locked"
  printf '%s\n' "$files"
fi
exit 1
