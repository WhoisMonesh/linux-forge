#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/onyx.py
#!/usr/bin/env python3
# Production automation script: onyx.py (automation-pycheck-script-on / sc296)
set -euo pipefail
LOG_PREFIX="[sc296]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting onyx.py"
# task: onyx
deprecated_script_val
log "Completed onyx.py"
EOF
chmod 0644 /opt/scripts/pycheck/onyx.py
