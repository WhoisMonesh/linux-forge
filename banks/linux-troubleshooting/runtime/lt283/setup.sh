#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-horizon
INVALID_CRON root /usr/local/bin/horizon.sh
EOF
