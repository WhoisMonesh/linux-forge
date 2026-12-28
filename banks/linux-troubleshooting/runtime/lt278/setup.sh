#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-fusion
INVALID_CRON root /usr/local/bin/fusion.sh
EOF
