#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/staging-stop
# Production configuration (staging-stop | middleware-ops/m099)
LEGACY_DRIFT_M099
# End managed section (m099)
EOF
