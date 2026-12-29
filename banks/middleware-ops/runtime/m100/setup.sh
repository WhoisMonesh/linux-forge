#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/staging-start
# Production configuration (staging-start | middleware-ops/m100)
deprecated_mw_val
# End managed section (m100)
EOF
