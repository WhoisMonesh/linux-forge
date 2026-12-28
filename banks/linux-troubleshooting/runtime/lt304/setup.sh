#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-onyx
INVALID_CRON root /usr/local/bin/onyx.sh
EOF
