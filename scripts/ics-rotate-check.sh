#!/usr/bin/env bash
set -euo pipefail
url="${1:?ics url required}"
conf="${2:-/etc/logrotate.conf}"
ok=0
logrotate -d "$conf" >/dev/null 2>&1 && ok=1
curl -fsSL "$url" | stdbuf -oL grep '^UID:' | while IFS=: read -r _ uid; do
  printf 'ics_logrotate_ready{uid="%s"} %d\n' "${uid%$'\r'}" "$ok"
done