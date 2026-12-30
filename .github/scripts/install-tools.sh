#!/usr/bin/env bash
# Install Hugo and Dart Sass into the given directory and print the PATH entries.
set -euo pipefail
source "$(dirname "$0")/../versions.env"
mkdir -p "$1/hugo"
curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz" | tar -xz -C "$1/hugo"
curl -fsSL "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz" | tar -xz -C "$1"
printf '%s\n' "$1/hugo" "$1/dart-sass"
