#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-data
# Scheduled maintenance for data
INVALID_CRON root /usr/local/bin/data.sh
EOF
