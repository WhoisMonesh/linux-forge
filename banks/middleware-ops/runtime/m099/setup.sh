#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/staging-stop
# Production configuration (staging-stop | middleware-ops/m099)
deprecated_mw_val
# End managed section (m099)
EOF
