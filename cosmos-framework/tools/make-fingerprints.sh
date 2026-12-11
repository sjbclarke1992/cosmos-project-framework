#!/usr/bin/env bash
# make-fingerprints.sh -- writes cosmos-framework/FINGERPRINTS, for a release.
# One line per framework file: its SHA-256 (taken with carriage returns removed, so Windows and Unix
# copies match), two spaces, and its path inside cosmos-framework/. The start check compares against it.
# Run it only when preparing a release; a project never runs it.
#
# Usage:   bash cosmos-framework/tools/make-fingerprints.sh

set -eu
fw="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$fw"
{
  echo "# SHA-256 of each framework file, carriage returns removed. Written by tools/make-fingerprints.sh."
  find . -type f ! -name FINGERPRINTS ! -path './.git/*' | sed 's#^\./##' | LC_ALL=C sort | while IFS= read -r rel; do
    printf '%s  %s\n' "$(tr -d '\r' < "$rel" | sha256sum | cut -d' ' -f1)" "$rel"
  done
} > FINGERPRINTS
echo "Wrote $fw/FINGERPRINTS"
