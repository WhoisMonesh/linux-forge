#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-lunar
INVALID_CRON root /usr/local/bin/lunar.sh
EOF
