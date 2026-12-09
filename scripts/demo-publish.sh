#!/usr/bin/env bash
# Build the site for GitHub Pages, commit, and push to main.
# Usage: bash scripts/demo-publish.sh "commit message"
set -euo pipefail
cd "$(dirname "$0")/.."
MSG="${1:-Update site}"

npm run build-ghp

if ! grep -q '/hx-demo/' docs/index.html; then
  echo "Build check failed: docs/index.html does not use the /hx-demo/ base path." >&2
  exit 1
fi

git add -A
if git diff --cached --quiet; then
  echo "Nothing changed, nothing to publish."
  exit 0
fi

git status --short
if [ "${YES:-}" != "1" ]; then
  read -r -p "Commit and push to main with message \"$MSG\"? [y/N] " ans
  [ "$ans" = "y" ] || [ "$ans" = "Y" ] || { echo "Cancelled."; exit 1; }
fi

git commit -m "$MSG"
git push origin main
echo "Pushed. GitHub Pages usually updates in 1-2 minutes: https://cap-hx.github.io/hx-demo/"
