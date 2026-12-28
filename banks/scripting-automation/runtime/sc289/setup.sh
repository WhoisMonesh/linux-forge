#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/mesh.py
#!/usr/bin/env python3
# Production automation script: mesh.py (automation-pycheck-script-me / sc289)
set -euo pipefail
LOG_PREFIX="[sc289]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting mesh.py"
# task: mesh
LEGACY_DRIFT_SC289
log "Completed mesh.py"
EOF
chmod 0644 /opt/scripts/pycheck/mesh.py
