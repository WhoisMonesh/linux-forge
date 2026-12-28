#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-evt
# Scheduled maintenance for evt
INVALID_CRON root /usr/local/bin/evt.sh
EOF
