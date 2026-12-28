#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-carbon
INVALID_CRON root /usr/local/bin/carbon.sh
EOF
