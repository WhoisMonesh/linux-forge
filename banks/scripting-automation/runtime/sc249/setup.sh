#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/apex.py
#!/usr/bin/env python3
# Production automation script: apex.py (automation-pycheck-script-ap / sc249)
set -euo pipefail
LOG_PREFIX="[sc249]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting apex.py"
# task: apex
deprecated_script_val
log "Completed apex.py"
EOF
chmod 0644 /opt/scripts/pycheck/apex.py
