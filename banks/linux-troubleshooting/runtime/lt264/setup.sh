#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cloud
INVALID_CRON root /usr/local/bin/cloud.sh
EOF
