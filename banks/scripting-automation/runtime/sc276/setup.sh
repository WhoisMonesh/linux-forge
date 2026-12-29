#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/iron.py
#!/usr/bin/env python3
# Production automation script: iron.py (automation-pycheck-script-ir / sc276)
set -euo pipefail
LOG_PREFIX="[sc276]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting iron.py"
# task: iron
deprecated_script_val
log "Completed iron.py"
EOF
chmod 0644 /opt/scripts/pycheck/iron.py
