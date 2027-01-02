#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/staging-stop
# Production configuration (staging-stop | middleware-ops/m099)
keepalive_disabled
# End managed section (m099)
EOF
