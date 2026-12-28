#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-beacon
INVALID_CRON root /usr/local/bin/beacon.sh
EOF
