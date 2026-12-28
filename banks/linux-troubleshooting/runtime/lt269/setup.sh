#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-ci
# Scheduled maintenance for ci
INVALID_CRON root /usr/local/bin/ci.sh
EOF
