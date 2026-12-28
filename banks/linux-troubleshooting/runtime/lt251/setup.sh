#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-alert
# Scheduled maintenance for alert
INVALID_CRON root /usr/local/bin/alert.sh
EOF
