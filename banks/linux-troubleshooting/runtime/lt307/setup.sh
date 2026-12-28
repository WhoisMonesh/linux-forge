#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-oxide
INVALID_CRON root /usr/local/bin/oxide.sh
EOF
