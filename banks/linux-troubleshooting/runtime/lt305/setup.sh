#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-kiosk
# Scheduled maintenance for kiosk
INVALID_CRON root /usr/local/bin/kiosk.sh
EOF
