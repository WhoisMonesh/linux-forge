#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-db
# Scheduled maintenance for db
INVALID_CRON root /usr/local/bin/db.sh
EOF
