#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-map
# Scheduled maintenance for map
INVALID_CRON root /usr/local/bin/map.sh
EOF
