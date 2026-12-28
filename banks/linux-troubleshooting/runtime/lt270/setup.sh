#!/usr/bin/env bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/fix-cli
# Scheduled maintenance for cli
INVALID_CRON root /usr/local/bin/cli.sh
EOF
