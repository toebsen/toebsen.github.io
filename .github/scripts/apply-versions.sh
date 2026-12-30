#!/usr/bin/env bash
# Stage the versions given in HUGO, SASS and THEME. Runs no downloaded code.
set -euo pipefail
cd "$(dirname "$0")/../.."
[[ $HUGO =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Unexpected Hugo version: $HUGO" >&2; exit 1; }
[[ $SASS =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Unexpected Dart Sass version: $SASS" >&2; exit 1; }
[[ $THEME =~ ^[0-9a-f]{40}$ ]] || { echo "Unexpected theme commit: $THEME" >&2; exit 1; }
printf 'HUGO_VERSION=%s\nDART_SASS_VERSION=%s\n' "$HUGO" "$SASS" > .github/versions.env
git add .github/versions.env
git update-index --cacheinfo "160000,$THEME,themes/hugo-coder"
