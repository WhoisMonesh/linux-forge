#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-bak
# Scheduled maintenance for bak
INVALID_CRON root /usr/local/bin/bak.sh
EOF
