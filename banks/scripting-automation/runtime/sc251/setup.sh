#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/beacon.py
#!/usr/bin/env python3
# Production automation script: beacon.py (automation-pycheck-script-be / sc251)
set -euo pipefail
LOG_PREFIX="[sc251]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting beacon.py"
# task: beacon
deprecated_script_val
log "Completed beacon.py"
EOF
chmod 0644 /opt/scripts/pycheck/beacon.py
