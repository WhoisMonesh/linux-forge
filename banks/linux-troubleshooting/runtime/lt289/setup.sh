#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-fw
# Scheduled maintenance for fw
INVALID_CRON root /usr/local/bin/fw.sh
EOF
