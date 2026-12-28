#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-hr
# Scheduled maintenance for hr
INVALID_CRON root /usr/local/bin/hr.sh
EOF
