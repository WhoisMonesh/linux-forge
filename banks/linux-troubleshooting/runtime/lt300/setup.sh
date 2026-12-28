#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-nimbus
INVALID_CRON root /usr/local/bin/nimbus.sh
EOF
