#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-node
INVALID_CRON root /usr/local/bin/node.sh
EOF
