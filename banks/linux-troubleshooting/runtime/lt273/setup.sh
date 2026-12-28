#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-crm
# Scheduled maintenance for crm
INVALID_CRON root /usr/local/bin/crm.sh
EOF
