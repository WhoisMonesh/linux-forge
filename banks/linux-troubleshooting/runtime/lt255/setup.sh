#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-theta
INVALID_CRON root /usr/local/bin/theta.sh
EOF
