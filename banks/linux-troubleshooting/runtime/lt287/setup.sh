#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-flow
# Scheduled maintenance for flow
INVALID_CRON root /usr/local/bin/flow.sh
EOF
