#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/disk-watch
# Production configuration (disk-watch | middleware-ops/m087)
LEGACY_DRIFT_M087
# End managed section (m087)
EOF
