#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cron
# Scheduled maintenance for cron
INVALID_CRON root /usr/local/bin/cron.sh
EOF
