#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/carbon.py
#!/usr/bin/env python3
# Production automation script: carbon.py (automation-pycheck-script-ca / sc253)
set -euo pipefail
LOG_PREFIX="[sc253]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting carbon.py"
# task: carbon
deprecated_script_val
log "Completed carbon.py"
EOF
chmod 0644 /opt/scripts/pycheck/carbon.py
