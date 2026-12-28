#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-granite
INVALID_CRON root /usr/local/bin/granite.sh
EOF
