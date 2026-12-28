#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/queue-depth
# Production configuration (queue-depth | middleware-ops/m088)
LEGACY_DRIFT_M088
# End managed section (m088)
EOF
