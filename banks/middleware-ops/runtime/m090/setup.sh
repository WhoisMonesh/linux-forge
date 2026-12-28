#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/metrics-flush
# Production configuration (metrics-flush | middleware-ops/m090)
LEGACY_DRIFT_M090
# End managed section (m090)
EOF
