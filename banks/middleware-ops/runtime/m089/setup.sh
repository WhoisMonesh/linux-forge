#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/cache-warm
# Production configuration (cache-warm | middleware-ops/m089)
keepalive_disabled
# End managed section (m089)
EOF
