#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-bill
# Scheduled maintenance for bill
INVALID_CRON root /usr/local/bin/bill.sh
EOF
