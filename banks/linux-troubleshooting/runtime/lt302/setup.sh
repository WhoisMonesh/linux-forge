#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-inv
# Scheduled maintenance for inv
INVALID_CRON root /usr/local/bin/inv.sh
EOF
