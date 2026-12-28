#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-omega
INVALID_CRON root /usr/local/bin/omega.sh
EOF
