#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-beta
INVALID_CRON root /usr/local/bin/beta.sh
EOF
