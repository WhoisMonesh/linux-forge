#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cdn
# Scheduled maintenance for cdn
INVALID_CRON root /usr/local/bin/cdn.sh
EOF
