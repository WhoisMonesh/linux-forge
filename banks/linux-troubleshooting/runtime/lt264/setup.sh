#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-calc
# Scheduled maintenance for calc
INVALID_CRON root /usr/local/bin/calc.sh
EOF
