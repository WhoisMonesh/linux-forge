#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-idx
# Scheduled maintenance for idx
INVALID_CRON root /usr/local/bin/idx.sh
EOF
