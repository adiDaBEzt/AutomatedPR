#!/usr/bin/env bash

set -euo pipefail

OUTPUT_FILE="${OUTPUT_FILE:-./artifacts/pr-review.md}"
PROMPT="${PROMPT:-Review @demo-app/index.html, @demo-app/app.js, @demo-app/styles.css, and @Containerfile for pull request readiness. Focus on DevOps demo quality, clarity, risks, and improvements. Format the output as markdown with sections.}"

# Check for API key
if [ -z "${BOBSHELL_API_KEY:-}" ]; then
  echo "ERROR: BOBSHELL_API_KEY environment variable is not set." >&2
  echo "Please set it with: export BOBSHELL_API_KEY='your-api-key'" >&2
  exit 1
fi

mkdir -p "$(dirname "${OUTPUT_FILE}")"

if ! command -v bob >/dev/null 2>&1; then
  echo "Bob Shell is not installed or not available on PATH." >&2
  exit 1
fi

echo "==> Running Bob Shell PR review (detached mode with API key)"
bob --accept-license --auth-method api-key -p "${PROMPT}" > "${OUTPUT_FILE}"
echo "==> Review saved to ${OUTPUT_FILE}"

# Made with Bob
