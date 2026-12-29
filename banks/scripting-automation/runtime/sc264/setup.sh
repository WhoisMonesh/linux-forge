#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/ember.py
#!/usr/bin/env python3
# Production automation script: ember.py (automation-pycheck-script-em / sc264)
set -euo pipefail
LOG_PREFIX="[sc264]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting ember.py"
# task: ember
deprecated_script_val
log "Completed ember.py"
EOF
chmod 0644 /opt/scripts/pycheck/ember.py
