#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-fed
# Scheduled maintenance for fed
INVALID_CRON root /usr/local/bin/fed.sh
EOF
