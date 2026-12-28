#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-log
# Scheduled maintenance for log
INVALID_CRON root /usr/local/bin/log.sh
EOF
