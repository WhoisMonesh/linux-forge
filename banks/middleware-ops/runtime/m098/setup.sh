#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/geoip-update
# Production configuration (geoip-update | middleware-ops/m098)
keepalive_disabled
# End managed section (m098)
EOF
