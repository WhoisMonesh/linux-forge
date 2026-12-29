#!/usr/bin/env bash
mkdir -p /opt/scripts/pycheck
cat <<'EOF' > /opt/scripts/pycheck/granite.py
#!/usr/bin/env python3
# Production automation script: granite.py (automation-pycheck-script-gr / sc272)
set -euo pipefail
LOG_PREFIX="[sc272]"
log() { printf "%s %s %s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$LOG_PREFIX" "$*"; }
trap 'log "ERROR: failed at line $LINENO"' ERR

log "Starting granite.py"
# task: granite
deprecated_script_val
log "Completed granite.py"
EOF
chmod 0644 /opt/scripts/pycheck/granite.py
