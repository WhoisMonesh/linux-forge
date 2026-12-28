#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/sec-scan
# Production configuration (sec-scan | middleware-ops/m092)
LEGACY_DRIFT_M092
# End managed section (m092)
EOF
