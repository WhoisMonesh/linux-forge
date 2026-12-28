#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-img
# Scheduled maintenance for img
INVALID_CRON root /usr/local/bin/img.sh
EOF
