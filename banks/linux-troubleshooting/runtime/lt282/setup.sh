#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-exp
# Scheduled maintenance for exp
INVALID_CRON root /usr/local/bin/exp.sh
EOF
