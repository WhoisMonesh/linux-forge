#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/jet.py
#!/usr/bin/env python3
# Production automation script: jet.py (automation-pycheck-script-je / sc278)
set -euo pipefail
LOG_PREFIX="[sc278]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting jet.py"
# task: jet
deprecated_script_val
log "Completed jet.py"
EOF
chmod 0644 /opt/scripts/pycheck/jet.py
