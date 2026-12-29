#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/lantern.py
#!/usr/bin/env python3
# Production automation script: lantern.py (automation-pycheck-script-la / sc281)
set -euo pipefail
LOG_PREFIX="[sc281]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting lantern.py"
# task: lantern
deprecated_script_val
log "Completed lantern.py"
EOF
chmod 0644 /opt/scripts/pycheck/lantern.py
