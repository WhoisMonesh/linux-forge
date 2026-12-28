#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-etl
# Scheduled maintenance for etl
INVALID_CRON root /usr/local/bin/etl.sh
EOF
