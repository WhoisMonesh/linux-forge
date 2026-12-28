#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-jade
INVALID_CRON root /usr/local/bin/jade.sh
EOF
