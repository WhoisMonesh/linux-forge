#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-echo
INVALID_CRON root /usr/local/bin/echo.sh
EOF
