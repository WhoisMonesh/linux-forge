#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-legacy
INVALID_CRON root /usr/local/bin/legacy.sh
EOF
