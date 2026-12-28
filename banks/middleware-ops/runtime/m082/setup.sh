#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/redis-bgsave
# Production configuration (redis-bgsave | middleware-ops/m082)
LEGACY_DRIFT_M082
# End managed section (m082)
EOF
