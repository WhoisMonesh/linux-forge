#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-key
# Scheduled maintenance for key
INVALID_CRON root /usr/local/bin/key.sh
EOF
