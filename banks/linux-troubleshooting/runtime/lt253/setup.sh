#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-app
# Scheduled maintenance for app
INVALID_CRON root /usr/local/bin/app.sh
EOF
