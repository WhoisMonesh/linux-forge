#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/echo.py
#!/usr/bin/env python3
# Production automation script: echo.py (automation-pycheck-script-ec / sc262)
set -euo pipefail
LOG_PREFIX="[sc262]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting echo.py"
# task: echo
deprecated_script_val
log "Completed echo.py"
EOF
chmod 0644 /opt/scripts/pycheck/echo.py
