#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-edge
# Scheduled maintenance for edge
INVALID_CRON root /usr/local/bin/edge.sh
EOF
