#!/usr/bin/env bash
# Resets main to the frozen "before" baseline (tag: demo-before) and force-pushes,
# so the live GitHub Pages site returns to the starting point.
# Usage:  bash scripts/demo-reset.sh
#         YES=1 bash scripts/demo-reset.sh   (skip the confirmation prompt)
set -euo pipefail
cd "$(dirname "$0")/.."

git rev-parse -q --verify refs/tags/demo-before >/dev/null || { echo "No demo-before tag found. Try: git fetch --tags"; exit 1; }
echo "This resets main to demo-before and force-pushes. Everything after the tag is lost."
if [ "${YES:-}" != "1" ]; then
  read -r -p "Continue? [y/N] " ans
  [ "$ans" = "y" ] || { echo "Cancelled."; exit 1; }
fi

git checkout main
git reset --hard demo-before
git push --force-with-lease origin main
echo
echo "Untracked files that survived the reset (review; 'git clean -fd' removes them):"
git clean -fdn
echo
echo "Live site rebuilds in about 1-2 minutes: https://cap-hx.github.io/hx-demo/"
