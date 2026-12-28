#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-flag
# Scheduled maintenance for flag
INVALID_CRON root /usr/local/bin/flag.sh
EOF
