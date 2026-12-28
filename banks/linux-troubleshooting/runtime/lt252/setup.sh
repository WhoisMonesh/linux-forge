#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-api
# Scheduled maintenance for api
INVALID_CRON root /usr/local/bin/api.sh
EOF
