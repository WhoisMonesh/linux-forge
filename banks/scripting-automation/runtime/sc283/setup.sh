#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/legacy.py
#!/usr/bin/env python3
# Production automation script: legacy.py (automation-pycheck-script-le / sc283)
set -euo pipefail
LOG_PREFIX="[sc283]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting legacy.py"
# task: legacy
deprecated_script_val
log "Completed legacy.py"
EOF
chmod 0644 /opt/scripts/pycheck/legacy.py
