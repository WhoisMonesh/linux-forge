#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/archive-logs
# Production configuration (archive-logs | middleware-ops/m094)
LEGACY_DRIFT_M094
# End managed section (m094)
EOF
