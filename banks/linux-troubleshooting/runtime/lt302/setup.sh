#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-nova
INVALID_CRON root /usr/local/bin/nova.sh
EOF
