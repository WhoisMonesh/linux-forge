#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-frost
INVALID_CRON root /usr/local/bin/frost.sh
EOF
