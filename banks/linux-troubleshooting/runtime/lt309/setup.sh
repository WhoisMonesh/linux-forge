#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-phoenix
INVALID_CRON root /usr/local/bin/phoenix.sh
EOF
