#!/usr/bin/env bash
# Compiles Tailwind (standalone CLI v4.x must be on PATH) to web/styles.css.
# Run before `jaspr build` / `jaspr serve`. Add --watch for dev.
set -euo pipefail
cd "$(dirname "$0")/.."
tailwindcss -i web/styles.tw.css -o web/styles.css --minify "$@"
