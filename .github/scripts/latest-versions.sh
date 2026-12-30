#!/usr/bin/env bash
# Print the latest Hugo, Dart Sass and theme versions as key=value lines. Needs gh.
set -euo pipefail
hugo=$(gh api repos/gohugoio/hugo/releases/latest --jq .tag_name)
sass=$(gh api repos/sass/dart-sass/releases/latest --jq .tag_name)
theme=$(gh api repos/luizdepra/hugo-coder/commits/HEAD --jq .sha)
printf 'hugo=%s\nsass=%s\ntheme=%s\n' "${hugo#v}" "$sass" "$theme"
