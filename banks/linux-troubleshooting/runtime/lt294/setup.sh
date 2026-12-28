#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-gw
# Scheduled maintenance for gw
INVALID_CRON root /usr/local/bin/gw.sh
EOF
