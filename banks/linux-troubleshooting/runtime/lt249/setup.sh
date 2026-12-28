#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-alpha
INVALID_CRON root /usr/local/bin/alpha.sh
EOF
