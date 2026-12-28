#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-core
# Scheduled maintenance for core
INVALID_CRON root /usr/local/bin/core.sh
EOF
