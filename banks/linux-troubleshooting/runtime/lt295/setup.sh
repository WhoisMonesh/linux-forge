#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-ha
# Scheduled maintenance for ha
INVALID_CRON root /usr/local/bin/ha.sh
EOF
