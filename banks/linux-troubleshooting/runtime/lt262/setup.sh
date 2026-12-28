#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cedar
INVALID_CRON root /usr/local/bin/cedar.sh
EOF
