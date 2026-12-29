#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/mercury.py
#!/usr/bin/env python3
# Production automation script: mercury.py (automation-pycheck-script-me / sc288)
set -euo pipefail
LOG_PREFIX="[sc288]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mercury.py"
# task: mercury
deprecated_script_val
log "Completed mercury.py"
EOF
chmod 0644 /opt/scripts/pycheck/mercury.py
