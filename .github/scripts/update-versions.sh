#!/usr/bin/env bash
# Move Hugo, Dart Sass and the theme to their latest versions. Needs gh.
set -euo pipefail
cd "$(dirname "$0")/../.."
hugo=$(gh api repos/gohugoio/hugo/releases/latest --jq .tag_name)
sass=$(gh api repos/sass/dart-sass/releases/latest --jq .tag_name)
printf 'HUGO_VERSION=%s\nDART_SASS_VERSION=%s\n' "${hugo#v}" "$sass" > .github/versions.env
git submodule update --init --remote themes/hugo-coder
