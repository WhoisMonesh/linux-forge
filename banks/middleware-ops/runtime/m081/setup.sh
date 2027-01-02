#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/db-dump
# Production configuration (db-dump | middleware-ops/m081)
keepalive_disabled
# End managed section (m081)
EOF
