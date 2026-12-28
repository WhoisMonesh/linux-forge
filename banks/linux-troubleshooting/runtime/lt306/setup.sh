#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-origin
INVALID_CRON root /usr/local/bin/origin.sh
EOF
