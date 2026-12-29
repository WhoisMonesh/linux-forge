#!/usr/bin/env bash
set -euo pipefail

# Host-side OTA watcher for linux-forge (no docker.sock mount needed).
# Polls /api/update/status every --interval seconds.
# With --check-only, exits 10 when an update is available (0 when up to date).

INTERVAL=120
URL="${LF_URL:-http://127.0.0.1:8091}"
CHECK_ONLY=0
AUTO_APPLY=0
PROFILE="lite"

while [ $# -gt 0 ]; do
  case "$1" in
    --interval) INTERVAL="${2:-120}"; shift 2 ;;
    --url) URL="${2:-$URL}"; shift 2 ;;
    --profile) PROFILE="${2:-lite}"; shift 2 ;;
    --check-only) CHECK_ONLY=1; shift ;;
    --auto-apply) AUTO_APPLY=1; shift ;;
    --help|-h)
      echo "usage: ota-watch.sh [--interval SEC] [--url URL] [--profile lite|apple|full] [--check-only] [--auto-apply]"
      exit 0
      ;;
    *) shift ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "linux-forge OTA watcher polling ${URL}/api/update/status every ${INTERVAL}s (profile=${PROFILE})"
while true; do
  STATUS="$(curl -fsS "${URL}/api/update/status" 2>/dev/null || true)"
  if [ -n "$STATUS" ]; then
    AVAIL="$(python3 -c 'import json,sys; d=json.loads(sys.argv[1]); print("1" if d.get("updateAvailable") else "0")' "$STATUS" 2>/dev/null || echo 0)"
    if [ "$AVAIL" = "1" ]; then
      echo "[$(date -u +%H:%M:%S)] Update available on ${URL}!"
      if [ "$CHECK_ONLY" -eq 1 ]; then
        exit 10
      fi
      if [ "$AUTO_APPLY" -eq 1 ]; then
        echo "==> Auto-applying update via linux-forge update --profile ${PROFILE}..."
        (cd "$REPO_ROOT" && ./lf update --profile "$PROFILE")
      fi
    fi
  fi
  if [ "$CHECK_ONLY" -eq 1 ]; then
    exit 0
  fi
  sleep "$INTERVAL"
done
