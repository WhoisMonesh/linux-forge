#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-iron
INVALID_CRON root /usr/local/bin/iron.sh
EOF
