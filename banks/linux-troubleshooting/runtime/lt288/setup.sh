#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-kite
INVALID_CRON root /usr/local/bin/kite.sh
EOF
