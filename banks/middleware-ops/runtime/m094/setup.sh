#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/archive-logs
# Production configuration (archive-logs | middleware-ops/m094)
keepalive_disabled
# End managed section (m094)
EOF
