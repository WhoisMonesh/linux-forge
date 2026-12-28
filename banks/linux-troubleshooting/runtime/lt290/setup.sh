#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-geo
# Scheduled maintenance for geo
INVALID_CRON root /usr/local/bin/geo.sh
EOF
