#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-fin
# Scheduled maintenance for fin
INVALID_CRON root /usr/local/bin/fin.sh
EOF
