#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/horizon.py
#!/usr/bin/env python3
# Production automation script: horizon.py (automation-pycheck-script-ho / sc275)
set -euo pipefail
LOG_PREFIX="[sc275]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting horizon.py"
# task: horizon
deprecated_script_val
log "Completed horizon.py"
EOF
chmod 0644 /opt/scripts/pycheck/horizon.py
