#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-ing
# Scheduled maintenance for ing
INVALID_CRON root /usr/local/bin/ing.sh
EOF
