#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/metrics-flush
# Production configuration (metrics-flush | middleware-ops/m090)
deprecated_mw_val
# End managed section (m090)
EOF
