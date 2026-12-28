#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-bus
# Scheduled maintenance for bus
INVALID_CRON root /usr/local/bin/bus.sh
EOF
