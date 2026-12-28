#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/geoip-update
# Production configuration (geoip-update | middleware-ops/m098)
LEGACY_DRIFT_M098
# End managed section (m098)
EOF
