#!/usr/bin/env bash
set -euo pipefail

MESSAGE="${1:?Usage: notify_macos.sh <message> [title]}"
TITLE="${2:-Agent Notification}"

if ! command -v osascript &>/dev/null; then
  echo "Error: osascript not found. This script requires macOS." >&2
  exit 1
fi

osascript -e "display notification \"${MESSAGE//\"/\\\"}\" with title \"${TITLE//\"/\\\"}\""
