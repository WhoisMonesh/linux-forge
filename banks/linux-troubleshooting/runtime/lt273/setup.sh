#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-falcon
INVALID_CRON root /usr/local/bin/falcon.sh
EOF
