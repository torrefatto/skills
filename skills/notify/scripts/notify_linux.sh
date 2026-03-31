#!/usr/bin/env bash
set -euo pipefail

MESSAGE="${1:?Usage: notify_linux.sh <message> [title]}"
TITLE="${2:-Agent Notification}"

if ! command -v notify-send &>/dev/null; then
  echo "Error: notify-send not found. Install libnotify (e.g. apt install libnotify-bin)." >&2
  exit 1
fi

notify-send "$TITLE" "$MESSAGE"
