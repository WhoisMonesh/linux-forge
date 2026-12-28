#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-mercury
INVALID_CRON root /usr/local/bin/mercury.sh
EOF
