#!/usr/bin/env bash
# run-check-lock-tests.sh -- runs check-lock.sh against every case in check-lock/cases.txt, as written
# and with Windows line endings. Exit 0 = every case passed.
#
# Usage:   bash cosmos-framework/tools/tests/run-check-lock-tests.sh [path to a check-lock.sh]
# The argument runs the cases against another copy, such as a deliberately broken one: a case that
# still passes against a broken copy is not testing anything (TESTING.md).

set -u
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
script="${1:-$here/../check-lock.sh}"
cases="$here/check-lock"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
pass=0; fail=0
while IFS='|' read -r fixture me want; do
  case "$fixture" in ''|'#'*) continue ;; esac
  for ending in lf crlf; do
    target="$cases/$fixture"
    if [ "$ending" = crlf ] && [ -f "$target" ]; then
      sed 's/$/\r/' "$target" > "$tmp/$fixture"; target="$tmp/$fixture"
    fi
    if [ -n "$me" ]; then bash "$script" --path "$target" --me "$me" >/dev/null 2>&1; got=$?
    else bash "$script" --path "$target" >/dev/null 2>&1; got=$?; fi
    if [ "$got" = "$want" ]; then pass=$((pass + 1))
    else fail=$((fail + 1)); echo "FAIL: $fixture ($ending) me='$me' wanted $want, got $got"; fi
  done
done < "$cases/cases.txt"
echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
