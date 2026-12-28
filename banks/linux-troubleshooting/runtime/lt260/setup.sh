#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-bridge
INVALID_CRON root /usr/local/bin/bridge.sh
EOF
