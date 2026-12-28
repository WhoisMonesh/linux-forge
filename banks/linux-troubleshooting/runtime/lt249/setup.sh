#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-acct
# Scheduled maintenance for acct
INVALID_CRON root /usr/local/bin/acct.sh
EOF
