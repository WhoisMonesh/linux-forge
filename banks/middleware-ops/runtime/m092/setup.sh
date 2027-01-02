#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/sec-scan
# Production configuration (sec-scan | middleware-ops/m092)
keepalive_disabled
# End managed section (m092)
EOF
