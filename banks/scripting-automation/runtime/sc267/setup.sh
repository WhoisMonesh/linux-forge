#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/flare.py
#!/usr/bin/env python3
# Production automation script: flare.py (automation-pycheck-script-fl / sc267)
set -euo pipefail
LOG_PREFIX="[sc267]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting flare.py"
# task: flare
deprecated_script_val
log "Completed flare.py"
EOF
chmod 0644 /opt/scripts/pycheck/flare.py
