#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/s3-sync
# Production configuration (s3-sync | middleware-ops/m085)
LEGACY_DRIFT_M085
# End managed section (m085)
EOF
