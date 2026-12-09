#!/usr/bin/env bash
# Builds the site for GitHub Pages, commits it, and freezes the "before" baseline
# (tag: demo-before, branch: baseline).
# Usage:  bash scripts/demo-baseline.sh            (first time)
#         bash scripts/demo-baseline.sh --force    (move an existing baseline)
#         YES=1 bash scripts/demo-baseline.sh      (skip the confirmation prompt)
set -euo pipefail
cd "$(dirname "$0")/.."

[ "$(git branch --show-current)" = "main" ] || { echo "Switch to the main branch first."; exit 1; }
if git rev-parse -q --verify refs/tags/demo-before >/dev/null && [ "${1:-}" != "--force" ]; then
  echo "Tag demo-before already exists. Re-run with --force to move the baseline."
  exit 1
fi

rm -rf _to_delete
echo "==> Building for GitHub Pages"
npm run build-ghp
grep -q "/hx-demo/" docs/index.html || { echo "docs/ paths look wrong (expected /hx-demo/). Stopping."; exit 1; }

echo "==> Files to be committed:"
git add -A
git status --short
if [ "${YES:-}" != "1" ]; then
  read -r -p "Commit and push these? [y/N] " ans
  [ "$ans" = "y" ] || { echo "Cancelled. Changes are staged; nothing was committed."; exit 1; }
fi

if git diff --cached --quiet; then
  echo "(nothing new to commit)"
else
  git commit -m "Custom HX Studio demo site"
fi
git tag -f demo-before
git branch -f baseline demo-before
git push origin main
git push --force origin baseline refs/tags/demo-before
echo
echo "Baseline frozen (tag demo-before, branch baseline)."
echo "Next: GitHub > Settings > Pages > Deploy from branch: main, folder /docs."
