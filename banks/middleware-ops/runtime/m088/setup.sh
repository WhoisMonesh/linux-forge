#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/queue-depth
# Production configuration (queue-depth | middleware-ops/m088)
deprecated_mw_val
# End managed section (m088)
EOF
